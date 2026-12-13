"""Antarmuka backend LLM. Pipeline hanya bergantung pada `LLMBackend`, bukan SDK tertentu.

`tag` membedakan panggilan yang promptnya sama tetapi harus dijawab terpisah (mis. run 1/2/3 dari kasus
yang sama), dan menjadi bagian kunci cache. Run ulang eksperimen dengan tag yang sama membaca cache.
"""

from __future__ import annotations

import hashlib
import json
import os
import re
import time
from pathlib import Path
from typing import Protocol

from . import config

DEEPSEEK_BASE_URL = "https://api.deepseek.com"  # endpoint kompatibel OpenAI; cek ulang di dokumentasi DeepSeek (T02)

_CODE_BLOCK = re.compile(r"```(?:js|javascript)[ \t]*\r?\n(.*?)```", re.S | re.I)
_THINK_BLOCK = re.compile(r"<think>.*?</think>", re.S | re.I)
_THINK_OPEN = re.compile(r"<think>.*$", re.S | re.I)
_THINK_CLOSE = re.compile(r"^.*?</think>", re.S | re.I)


class LLMBackend(Protocol):
    name: str

    def complete(self, system: str, user: str, temperature: float, tag: str = "") -> str: ...


class MockBackend:
    """Untuk test dan gerbang G1: mengembalikan balasan tetap, atau berurutan jika diberi list."""

    name = "mock"

    def __init__(self, reply: str | list[str] = '```js\nregister("chat", (event) => ChatLib.chat("hi"));\n```') -> None:
        self.replies = list(reply) if isinstance(reply, list) else [reply]
        self.calls: list[dict] = []

    def complete(self, system: str, user: str, temperature: float, tag: str = "") -> str:
        self.calls.append({"system": system, "user": user, "temperature": temperature, "tag": tag})
        i = min(len(self.calls) - 1, len(self.replies) - 1)
        return self.replies[i]


def _is_retryable(exc: Exception) -> bool:
    """Retry untuk rate limit (429), error server (5xx), timeout, atau gangguan koneksi."""
    status = getattr(exc, "status_code", None)
    if status is not None:
        return status == 429 or 500 <= status < 600
    if isinstance(exc, (TimeoutError, ConnectionError)):
        return True
    cls_names = {c.__name__ for c in type(exc).__mro__}
    return bool(cls_names & {"RateLimitError", "APITimeoutError", "APIConnectionError", "InternalServerError"})


class _OpenAICompatBackend:
    """Backend chat completions kompatibel OpenAI dengan cache lokal dan retry eksponensial."""

    name = "openai"
    _default_base_url = DEEPSEEK_BASE_URL
    _key_envs: tuple[str, ...] = ("LLM_API_KEY",)

    def __init__(
        self,
        model: str | None = None,
        cache_dir: Path | None = None,
        client=None,
        base_url: str | None = None,
        api_key: str | None = None,
        max_tokens: int | None = None,
        timeout: float = 60.0,
        max_retries: int = 3,
        backoff_base: float = 1.0,
    ) -> None:
        self.model = model or os.environ.get("LLM_MODEL") or config.LLM_MODEL
        self.cache_dir = Path(cache_dir or config.RESULTS_DIR / "_cache")
        self.base_url = base_url or os.environ.get("LLM_BASE_URL") or self._default_base_url
        self._api_key = api_key
        self.max_tokens = config.MAX_TOKENS if max_tokens is None else max_tokens
        self.timeout = timeout
        self.max_retries = max_retries
        self.backoff_base = backoff_base
        self._client = client
        self.api_calls = 0  # panggilan nyata (bukan dari cache) di proses ini

    def _resolve_api_key(self) -> str:
        if self._api_key:
            return self._api_key
        for env_name in self._key_envs:
            val = os.environ.get(env_name)
            if val:
                return val
        raise RuntimeError(f"{' atau '.join(self._key_envs)} belum di-set")

    def _get_client(self):
        if self._client is None:
            from openai import OpenAI

            self._client = OpenAI(
                api_key=self._resolve_api_key(),
                base_url=self.base_url,
                timeout=self.timeout,
                max_retries=0,
            )
        return self._client

    def cache_key(self, system: str, user: str, temperature: float, tag: str) -> str:
        payload = json.dumps(
            {
                "model": self.model,
                "system": system,
                "user": user,
                "temperature": temperature,
                "max_tokens": self.max_tokens,
                "tag": tag,
                "base_url": self.base_url,
            },
            sort_keys=True,
            ensure_ascii=False,
        )
        return hashlib.sha256(payload.encode("utf-8")).hexdigest()

    def _request_with_retry(self, system: str, user: str, temperature: float):
        client = self._get_client()
        for attempt in range(self.max_retries + 1):
            try:
                return client.chat.completions.create(
                    model=self.model,
                    messages=[{"role": "system", "content": system}, {"role": "user", "content": user}],
                    temperature=temperature,
                    max_tokens=self.max_tokens,
                    timeout=self.timeout,
                )
            except Exception as exc:
                if attempt >= self.max_retries or not _is_retryable(exc):
                    raise
                time.sleep(self.backoff_base * (2 ** attempt))

    def complete(self, system: str, user: str, temperature: float, tag: str = "") -> str:
        key = self.cache_key(system, user, temperature, tag)
        path = self.cache_dir / f"{key}.json"
        if path.exists():
            return json.loads(path.read_text(encoding="utf-8"))["content"]
        resp = self._request_with_retry(system, user, temperature)
        self.api_calls += 1
        content = resp.choices[0].message.content or ""
        raw = resp.model_dump() if hasattr(resp, "model_dump") else None
        self.cache_dir.mkdir(parents=True, exist_ok=True)
        path.write_text(
            json.dumps(
                {
                    "request": {
                        "model": self.model,
                        "system": system,
                        "user": user,
                        "temperature": temperature,
                        "max_tokens": self.max_tokens,
                        "tag": tag,
                    },
                    "response": raw,
                    "content": content,
                },
                ensure_ascii=False,
                indent=2,
            ),
            encoding="utf-8",
        )
        return content


class DeepSeekBackend(_OpenAICompatBackend):
    """DeepSeek lewat klien `openai`. API key HANYA dari env LLM_API_KEY. Respons mentah di-cache."""

    name = "deepseek"
    _default_base_url = DEEPSEEK_BASE_URL
    _key_envs = ("LLM_API_KEY",)


class NanoGPTBackend(_OpenAICompatBackend):
    """NanoGPT lewat klien `openai`. API key dari argumen, NANOGPT_API_KEY, lalu LLM_API_KEY."""

    name = "nanogpt"
    _default_base_url = config.NANOGPT_BASE_URL
    _key_envs = ("NANOGPT_API_KEY", "LLM_API_KEY")


def _strip_thinking(text: str) -> str:
    cleaned = _THINK_BLOCK.sub("", text)
    if re.search(r"</think>", cleaned, re.I):
        cleaned = _THINK_CLOSE.sub("", cleaned)
    if re.search(r"<think>", cleaned, re.I):
        cleaned = _THINK_OPEN.sub("", cleaned)
    return cleaned.strip() if len(cleaned) != len(text) else text


def extract_code(response: str) -> str:
    """Blok ```js pertama setelah membuang blok <think>; jika tidak ada, seluruh respons (T33)."""
    cleaned = _strip_thinking(response)
    m = _CODE_BLOCK.search(cleaned)
    return m.group(1) if m else cleaned
