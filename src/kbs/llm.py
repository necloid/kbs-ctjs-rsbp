"""Antarmuka backend LLM. Pipeline hanya bergantung pada `LLMBackend`, bukan SDK tertentu.

`tag` membedakan panggilan yang promptnya sama tetapi harus dijawab terpisah (mis. run 1/2/3 dari kasus
yang sama), dan menjadi bagian kunci cache. Run ulang eksperimen dengan tag yang sama membaca cache.
"""

from __future__ import annotations

import hashlib
import json
import os
import re
from pathlib import Path
from typing import Protocol

from . import config

DEEPSEEK_BASE_URL = "https://api.deepseek.com"  # endpoint kompatibel OpenAI; cek ulang di dokumentasi DeepSeek (T02)

_CODE_BLOCK = re.compile(r"```(?:js|javascript)[ \t]*\r?\n(.*?)```", re.S | re.I)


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


class DeepSeekBackend:
    """DeepSeek lewat klien `openai`. API key HANYA dari env LLM_API_KEY. Respons mentah di-cache.

    Penyedia lain yang kompatibel OpenAI bisa dipakai. Model dan URL endpoint: argumen, lalu env
    LLM_MODEL / LLM_BASE_URL, lalu bawaan (config.LLM_MODEL / DEEPSEEK_BASE_URL).
    """

    name = "deepseek"

    def __init__(self, model: str | None = None, cache_dir: Path | None = None, client=None,
                 base_url: str | None = None) -> None:
        self.model = model or os.environ.get("LLM_MODEL") or config.LLM_MODEL
        self.cache_dir = Path(cache_dir or config.RESULTS_DIR / "_cache")
        self.base_url = base_url or os.environ.get("LLM_BASE_URL") or DEEPSEEK_BASE_URL
        self._client = client
        self.api_calls = 0  # panggilan nyata (bukan dari cache) di proses ini

    def _get_client(self):
        if self._client is None:
            key = os.environ.get("LLM_API_KEY")
            if not key:
                raise RuntimeError("LLM_API_KEY belum di-set")
            from openai import OpenAI

            self._client = OpenAI(api_key=key, base_url=self.base_url)
        return self._client

    def cache_key(self, system: str, user: str, temperature: float, tag: str) -> str:
        payload = json.dumps({"model": self.model, "system": system, "user": user,
                              "temperature": temperature, "tag": tag, "base_url": self.base_url}, sort_keys=True, ensure_ascii=False)
        return hashlib.sha256(payload.encode("utf-8")).hexdigest()

    def complete(self, system: str, user: str, temperature: float, tag: str = "") -> str:
        key = self.cache_key(system, user, temperature, tag)
        path = self.cache_dir / f"{key}.json"
        if path.exists():
            return json.loads(path.read_text(encoding="utf-8"))["content"]
        resp = self._get_client().chat.completions.create(
            model=self.model,
            messages=[{"role": "system", "content": system}, {"role": "user", "content": user}],
            temperature=temperature,
        )
        self.api_calls += 1
        content = resp.choices[0].message.content or ""
        raw = resp.model_dump() if hasattr(resp, "model_dump") else None
        self.cache_dir.mkdir(parents=True, exist_ok=True)
        path.write_text(json.dumps({
            "request": {"model": self.model, "system": system, "user": user, "temperature": temperature, "tag": tag},
            "response": raw,
            "content": content,
        }, ensure_ascii=False, indent=2), encoding="utf-8")
        return content


def extract_code(response: str) -> str:
    """Blok ```js pertama; jika tidak ada, seluruh respons (rencana proyek, T33)."""
    m = _CODE_BLOCK.search(response)
    return m.group(1) if m else response
