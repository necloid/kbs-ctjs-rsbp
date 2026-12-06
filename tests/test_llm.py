"""Test backend LLM (T33) tanpa panggilan jaringan."""

from types import SimpleNamespace

import pytest

from kbs.llm import DeepSeekBackend, MockBackend, extract_code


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
    monkeypatch.delenv("DEEPSEEK_API_KEY", raising=False)
    with pytest.raises(RuntimeError, match="DEEPSEEK_API_KEY"):
        DeepSeekBackend(cache_dir=tmp_path).complete("s", "u", 0.0)


def test_cache_file_never_contains_key(tmp_path, monkeypatch):
    monkeypatch.setenv("DEEPSEEK_API_KEY", "sk-secret-123")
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
