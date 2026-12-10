"""Test ui/server.py: data store, potongan source, serialisasi hasil cek, dan endpoint HTTP.

Store dan endpoint diuji dengan folder hasil palsu dan pemeriksa palsu (tanpa Prolog). Satu test
ujung ke ujung memakai KB asli dan dilewati jika swipl/node tidak ada.
"""

import json
import shutil
import sys
import threading
import urllib.error
import urllib.request
from pathlib import Path

import pytest

sys.path.insert(0, str(Path(__file__).resolve().parents[1] / "ui"))

import server  # noqa: E402
from kbs.verdict import ApiUsage, Evidence, Status, Verdict  # noqa: E402

CASE = {"id": "chat-01", "category": "chat_basic", "level": 1, "request": "Kirim pesan",
        "required_apis": ["ChatLib.chat"], "forbidden_apis": ["Message"]}


def _result(config_name: str, run: int, status: str) -> dict:
    return {"case_id": "chat-01", "config": config_name, "run": run, "model": "m", "final_status": status,
            "final_code": "x", "attempts": [{"code": "x", "syntax_ok": True, "verdicts": []}]}


@pytest.fixture
def tree(tmp_path):
    res = tmp_path / "results"
    for c in ("llm_only", "llm_kbs"):
        (res / c).mkdir(parents=True)
    (res / "llm_only" / "chat-01_1.json").write_text(json.dumps(_result("llm_only", 1, "VALIDATION_FAILED")))
    kbs = _result("llm_kbs", 1, "SUCCESS")
    kbs["attempts"].append({"code": "y", "syntax_ok": True, "verdicts": [], "repair_prompt": "fix"})
    (res / "llm_kbs" / "chat-01_1.json").write_text(json.dumps(kbs))
    (res / "metrics.json").write_text(json.dumps({"n_results": 2}))
    (res / "tables").mkdir()
    (res / "tables" / "summary.csv").write_text("config,rate\nllm_only,0.5\n")
    (res / "figures").mkdir()
    (res / "figures" / "a.png").write_bytes(b"\x89PNG")
    cases = tmp_path / "cases"
    cases.mkdir()
    (cases / "chat_basic.jsonl").write_text(json.dumps(CASE) + "\n")
    vendor = tmp_path / "vendor"
    (vendor / "src").mkdir(parents=True)
    (vendor / "src" / "A.kt").write_text("\n".join(f"line {i}" for i in range(1, 21)))
    (tmp_path / "secret.txt").write_text("no")
    return tmp_path


@pytest.fixture
def store(tree):
    return server.Store(tree / "results", tree / "cases", tree / "vendor")


def test_store_index_lists_status_per_case_config_run(store):
    idx = store.index()
    assert idx["cases"][0]["id"] == "chat-01"
    assert idx["status"]["chat-01"] == {"llm_only": {"1": "VALIDATION_FAILED"}, "llm_kbs": {"1": "SUCCESS"}}
    assert idx["configs"] == ["llm_only", "llm_context", "llm_kbs"]
    assert idx["repaired"] == {"chat-01": ["1"]}


def test_store_result_known_and_unknown(store):
    assert store.result("chat-01", "llm_kbs", "1")["final_status"] == "SUCCESS"
    assert store.result("chat-01", "llm_context", "1") is None
    assert store.result("../secret", "llm_kbs", "1") is None
    assert store.result("chat-01", "../..", "1") is None


def test_store_metrics_tables_figures(store):
    m = store.metrics()
    assert m["metrics"] == {"n_results": 2}
    assert m["tables"]["summary"] == [{"config": "llm_only", "rate": "0.5"}]
    assert m["figures"] == ["a.png"]
    assert store.figure("a.png") == b"\x89PNG"
    assert store.figure("../metrics.json") is None


def test_source_snippet_and_traversal(store):
    snip = store.source("src/A.kt", 10, radius=2)
    assert snip["lines"] == [[8, "line 8"], [9, "line 9"], [10, "line 10"], [11, "line 11"], [12, "line 12"]]
    assert store.source("../secret.txt", 1) is None
    assert store.source("src/missing.kt", 1) is None


def test_serialize_check_includes_issues_for_unsupported():
    bad = Verdict(ApiUsage("call", "ChatLib", "getChatMessage", 1, 2), Status.UNSUPPORTED, "removed", "R2",
                  replacement="event.message", evidence=(Evidence("removed_method(...)", "docs/MIGRATION.md", 7),))
    ok = Verdict(ApiUsage("call", "ChatLib", "chat", 1, 3), Status.VERIFIED, "declared", "R1",
                 evidence=(Evidence("method(...)", "src/ChatLib.kt", 31),))
    ev = {"code": "c", "syntax_ok": True, "syntax_error": "", "custom_triggers": [],
          "verdict_objs": [bad, ok], "htypes": ["outdated", None]}
    out = server.serialize_check(ev)
    assert out["status"] == "FAILED"
    assert [v["status"] for v in out["verdicts"]] == ["UNSUPPORTED", "VERIFIED"]
    assert out["verdicts"][0]["hallucination_type"] == "outdated"
    assert len(out["issues"]) == 1 and "R2" in out["issues"][0]
    json.dumps(out)


@pytest.fixture
def live(store):
    calls = []

    def checker(code):
        calls.append(code)
        return {"status": "SUCCESS", "verdicts": [], "issues": []}

    httpd = server.make_server(store, checker, port=0)
    t = threading.Thread(target=httpd.serve_forever, daemon=True)
    t.start()
    yield f"http://127.0.0.1:{httpd.server_address[1]}", calls
    httpd.shutdown()


def _get(url):
    with urllib.request.urlopen(url) as r:
        return r.status, r.headers.get("Content-Type"), r.read()


def test_http_endpoints(live):
    base, calls = live
    status, ctype, body = _get(base + "/")
    assert status == 200 and "text/html" in ctype
    assert json.loads(_get(base + "/api/index")[2])["cases"][0]["id"] == "chat-01"
    assert json.loads(_get(base + "/api/result?case=chat-01&config=llm_kbs&run=1")[2])["final_status"] == "SUCCESS"
    assert _get(base + "/api/figure?name=a.png")[1] == "image/png"
    req = urllib.request.Request(base + "/api/check", data=json.dumps({"code": "let a"}).encode(),
                                 headers={"Content-Type": "application/json"}, method="POST")
    with urllib.request.urlopen(req) as r:
        assert json.loads(r.read())["status"] == "SUCCESS"
    assert calls == ["let a"]


def test_http_not_found(live):
    base, _ = live
    for path in ("/api/result?case=../x&config=llm_kbs&run=1", "/api/nope", "/api/figure?name=../metrics.json"):
        with pytest.raises(urllib.error.HTTPError) as e:
            urllib.request.urlopen(base + path)
        assert e.value.code == 404


@pytest.mark.skipif(shutil.which("swipl") is None or shutil.which("node") is None, reason="butuh swipl dan node")
def test_real_checker_flags_removed_api():
    from kbs.kb import KnowledgeBase
    check = server.make_checker(KnowledgeBase())
    out = check('register("chat", (event) => {\n  ChatLib.chat(ChatLib.getChatMessage(event));\n});\n')
    assert out["syntax_ok"] is True
    bad = [v for v in out["verdicts"] if v["status"] == "UNSUPPORTED"]
    assert any(v["usage"]["member"] == "getChatMessage" for v in bad)
    assert out["status"] == "FAILED" and out["issues"]
