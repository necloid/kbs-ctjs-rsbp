"""Test backend LLM (T33) tanpa panggilan jaringan."""

import os
from types import SimpleNamespace

import pytest

from kbs import config
from kbs.llm import DeepSeekBackend, MockBackend, NanoGPTBackend, extract_code


class FakeCompletions:
    def __init__(self):
        self.calls = []

    def create(self, **kw):
        self.calls.append(kw)
        msg = SimpleNamespace(content=f"```js\n// reply {len(self.calls)}\n```")
        return SimpleNamespace(choices=[SimpleNamespace(message=msg)], model_dump=lambda: {"id": len(self.calls)})


def fake_client():
    comp = FakeCompletions()
    return SimpleNamespace(chat=SimpleNamespace(completions=comp)), comp


def test_second_identical_call_reads_cache(tmp_path):
    client, comp = fake_client()
    b = DeepSeekBackend(model="m", cache_dir=tmp_path, client=client)
    r1 = b.complete("sys", "user", 0.0, tag="case/llm_only/1")
    r2 = b.complete("sys", "user", 0.0, tag="case/llm_only/1")
    assert r1 == r2 and len(comp.calls) == 1 and b.api_calls == 1
    assert comp.calls[0]["model"] == "m" and comp.calls[0]["temperature"] == 0.0
    # backend baru (proses baru) tetap membaca cache yang sama
    client2, comp2 = fake_client()
    b2 = DeepSeekBackend(model="m", cache_dir=tmp_path, client=client2)
    assert b2.complete("sys", "user", 0.0, tag="case/llm_only/1") == r1 and comp2.calls == []


def test_tag_separates_runs(tmp_path):
    client, comp = fake_client()
    b = DeepSeekBackend(model="m", cache_dir=tmp_path, client=client)
    b.complete("s", "u", 0.0, tag="run1")
    b.complete("s", "u", 0.0, tag="run2")
    assert len(comp.calls) == 2


def test_missing_key_raises(tmp_path, monkeypatch):
    monkeypatch.delenv("LLM_API_KEY", raising=False)
    with pytest.raises(RuntimeError, match="LLM_API_KEY"):
        DeepSeekBackend(cache_dir=tmp_path).complete("s", "u", 0.0)


def test_cache_file_never_contains_key(tmp_path, monkeypatch):
    monkeypatch.setenv("LLM_API_KEY", "sk-secret-123")
    client, _ = fake_client()
    b = DeepSeekBackend(model="m", cache_dir=tmp_path, client=client)
    b.complete("s", "u", 0.0)
    for f in tmp_path.iterdir():
        assert "sk-secret-123" not in f.read_text(encoding="utf-8")


def test_extract_code():
    assert extract_code("bla\n```js\nA();\n```\n```js\nB();\n```") == "A();\n"
    assert extract_code("```javascript\nC();\n```") == "C();\n"
    assert extract_code("no block here") == "no block here"


def test_mock_sequence():
    m = MockBackend(["a", "b"])
    assert [m.complete("s", "u", 0.0) for _ in range(3)] == ["a", "b", "b"]


def test_base_url_from_env(tmp_path, monkeypatch):
    monkeypatch.setenv("LLM_BASE_URL", "https://example.test/v1")
    assert DeepSeekBackend(cache_dir=tmp_path).base_url == "https://example.test/v1"


def test_empty_base_url_uses_default(tmp_path, monkeypatch):
    monkeypatch.setenv("LLM_BASE_URL", "")
    assert DeepSeekBackend(cache_dir=tmp_path).base_url == "https://api.deepseek.com"


def test_run_loads_dotenv_for_deepseek(tmp_path, monkeypatch):
    from kbs import config, llm, run

    (tmp_path / ".env").write_text("LLM_API_KEY=from-dotenv\n", encoding="utf-8")
    monkeypatch.setattr(config, "ROOT", tmp_path)
    monkeypatch.setenv("LLM_API_KEY", "")  # agar monkeypatch memulihkan env setelah test
    monkeypatch.delenv("LLM_API_KEY")
    seen = {}

    class FakeBackend:
        api_calls = 0

        def __init__(self):
            seen["key"] = os.environ.get("LLM_API_KEY")

    monkeypatch.setattr(llm, "DeepSeekBackend", FakeBackend)
    done = tmp_path / "llm_only" / "event-02_1.json"  # sudah ada hasil: tidak ada run yang dijalankan
    done.parent.mkdir()
    done.write_text("{}", encoding="utf-8")
    assert run.main(["--config", "llm_only", "--ids", "event-02", "--runs", "1",
                     "--backend", "deepseek", "--yes", "--out", str(tmp_path)]) == 0
    assert seen["key"] == "from-dotenv"


def test_model_from_env(tmp_path, monkeypatch):
    monkeypatch.setenv("LLM_MODEL", "other-model")
    assert DeepSeekBackend(cache_dir=tmp_path).model == "other-model"


def test_cache_separates_providers(tmp_path):
    a = DeepSeekBackend(model="m", cache_dir=tmp_path, base_url="https://a.test")
    b = DeepSeekBackend(model="m", cache_dir=tmp_path, base_url="https://b.test")
    assert a.cache_key("s", "u", 0.0, "t") != b.cache_key("s", "u", 0.0, "t")


def test_nanogpt_defaults_and_key_precedence(tmp_path, monkeypatch):
    monkeypatch.delenv("NANOGPT_API_KEY", raising=False)
    monkeypatch.delenv("LLM_API_KEY", raising=False)
    monkeypatch.delenv("LLM_BASE_URL", raising=False)
    monkeypatch.delenv("LLM_MODEL", raising=False)

    b = NanoGPTBackend(cache_dir=tmp_path)
    assert b.name == "nanogpt"
    assert b.base_url == config.NANOGPT_BASE_URL == "https://nano-gpt.com/api/v1"
    assert b.model == config.LLM_MODEL == "deepseek/deepseek-v4.1-flash-1017"
    assert b.max_tokens == config.MAX_TOKENS

    with pytest.raises(RuntimeError, match="NANOGPT_API_KEY"):
        b.complete("s", "u", 0.0)

    monkeypatch.setenv("LLM_API_KEY", "llm-fallback")
    assert b._resolve_api_key() == "llm-fallback"
    monkeypatch.setenv("NANOGPT_API_KEY", "nanogpt-primary")
    assert b._resolve_api_key() == "nanogpt-primary"
    assert NanoGPTBackend(cache_dir=tmp_path, api_key="explicit-arg")._resolve_api_key() == "explicit-arg"


def test_nanogpt_forwards_max_tokens_and_timeout(tmp_path):
    client, comp = fake_client()
    b = NanoGPTBackend(cache_dir=tmp_path, client=client, max_tokens=2048, timeout=30.0)
    b.complete("sys", "user", 0.0, tag="t1")
    assert comp.calls[0]["max_tokens"] == 2048
    assert comp.calls[0]["timeout"] == 30.0
    assert comp.calls[0]["model"] == config.LLM_MODEL


def test_retry_on_429_and_5xx_with_exponential_backoff(tmp_path, monkeypatch):
    class HttpErr(Exception):
        def __init__(self, status_code):
            super().__init__(f"HTTP {status_code}")
            self.status_code = status_code

    attempts = 0
    sleeps = []
    monkeypatch.setattr("kbs.llm.time.sleep", sleeps.append)

    class FlakyCompletions:
        def create(self, **kw):
            nonlocal attempts
            attempts += 1
            if attempts == 1:
                raise HttpErr(429)
            if attempts == 2:
                raise HttpErr(503)
            msg = SimpleNamespace(content="```js\nChatLib.chat('ok');\n```")
            return SimpleNamespace(choices=[SimpleNamespace(message=msg)], model_dump=lambda: {"ok": True})

    client = SimpleNamespace(chat=SimpleNamespace(completions=FlakyCompletions()))
    b = NanoGPTBackend(cache_dir=tmp_path, client=client, backoff_base=0.5, max_retries=3)
    out = b.complete("sys", "user", 0.0, tag="retry")
    assert "ChatLib.chat('ok')" in out
    assert attempts == 3
    assert sleeps == [0.5, 1.0]


def test_retry_on_timeout_error(tmp_path, monkeypatch):
    attempts = 0
    sleeps = []
    monkeypatch.setattr("kbs.llm.time.sleep", sleeps.append)

    class TimeoutCompletions:
        def create(self, **kw):
            nonlocal attempts
            attempts += 1
            if attempts == 1:
                raise TimeoutError("timed out")
            msg = SimpleNamespace(content="```js\nChatLib.chat('ok');\n```")
            return SimpleNamespace(choices=[SimpleNamespace(message=msg)], model_dump=lambda: {})

    client = SimpleNamespace(chat=SimpleNamespace(completions=TimeoutCompletions()))
    b = NanoGPTBackend(cache_dir=tmp_path, client=client, backoff_base=1.0, max_retries=2)
    b.complete("sys", "user", 0.0)
    assert attempts == 2 and sleeps == [1.0]


def test_fail_fast_on_non_retryable_4xx(tmp_path, monkeypatch):
    class AuthErr(Exception):
        status_code = 401

    attempts = 0
    sleeps = []
    monkeypatch.setattr("kbs.llm.time.sleep", sleeps.append)

    class BadCompletions:
        def create(self, **kw):
            nonlocal attempts
            attempts += 1
            raise AuthErr("unauthorized")

    client = SimpleNamespace(chat=SimpleNamespace(completions=BadCompletions()))
    b = NanoGPTBackend(cache_dir=tmp_path, client=client, backoff_base=1.0, max_retries=3)
    with pytest.raises(AuthErr):
        b.complete("sys", "user", 0.0)
    assert attempts == 1 and sleeps == []


def test_extract_code_strips_think_tags():
    with_inner_fence = "<think>\nDraft:\n```js\ndraft();\n```\n</think>\n```js\nfinal();\n```"
    assert extract_code(with_inner_fence) == "final();\n"
    closing_only = "some thoughts\n</think>\n```javascript\nrun();\n```"
    assert extract_code(closing_only) == "run();\n"
    unclosed = "<think>\nnever finished thinking"
    assert extract_code(unclosed) == ""


def test_run_loads_dotenv_for_nanogpt(tmp_path, monkeypatch):
    from kbs import llm, run

    (tmp_path / ".env").write_text("NANOGPT_API_KEY=nano-from-dotenv\n", encoding="utf-8")
    monkeypatch.setattr(config, "ROOT", tmp_path)
    monkeypatch.setenv("NANOGPT_API_KEY", "")
    monkeypatch.delenv("NANOGPT_API_KEY")
    seen = {}

    class FakeBackend:
        api_calls = 0

        def __init__(self):
            seen["key"] = os.environ.get("NANOGPT_API_KEY")

    monkeypatch.setattr(llm, "NanoGPTBackend", FakeBackend)
    done = tmp_path / "llm_only" / "event-02_1.json"
    done.parent.mkdir()
    done.write_text("{}", encoding="utf-8")
    assert run.main(["--config", "llm_only", "--ids", "event-02", "--runs", "1",
                     "--backend", "nanogpt", "--yes", "--out", str(tmp_path)]) == 0
    assert seen["key"] == "nano-from-dotenv"
