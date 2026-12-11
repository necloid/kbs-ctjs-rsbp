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
    for path in ("/api/result?case=../x&config=llm_kbs&run=1", "/api/nope", "/api/figure?name=../metrics.json",
                 "/api/context?case=chat-01"):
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


SIGS = {"ChatLib": {"chat": [{"kind": "method", "params": [{"name": "text", "type": "Any?", "optional": False,
                                                            "vararg": False}], "return_type": None}]},
        "CommandTrigger": {"setName": [{"kind": "method", "params": [
            {"name": "name", "type": "String", "optional": False, "vararg": False},
            {"name": "overrideExisting", "type": "Boolean", "optional": True, "vararg": False}],
            "return_type": "CommandTrigger"}]}}


def _verdict(kind, owner, member, fact):
    return {"usage": {"kind": kind, "owner": owner, "member": member}, "status": "VERIFIED",
            "evidence": [{"fact": "trigger(command,'CommandTrigger')"}, {"fact": fact}]}


def test_signer_uses_declaring_owner_from_evidence(tmp_path):
    p = tmp_path / "sig.json"
    p.write_text(json.dumps(SIGS))
    s = server.Signer(p)
    assert s.lines(_verdict("call", "ChatLib", "chat", "method('ChatLib',chat,1,1)")) == ["ChatLib.chat(text: Any?)"]
    # modifier: usage.owner adalah nama trigger, owner sebenarnya dari fakta method/4
    assert s.lines(_verdict("chain", "command", "setName", "method('CommandTrigger',setName,1,2)")) == [
        "CommandTrigger.setName(name: String, overrideExisting?: Boolean): CommandTrigger"]
    assert s.lines({"usage": {"member": "nope"}, "evidence": []}) == []
    assert server.Signer(tmp_path / "missing.json").lines(_verdict("call", "ChatLib", "chat", "method(ChatLib,chat,1,1)")) == []


def test_store_context_and_baseline(tree):
    ctx = tree / "context"
    ctx.mkdir()
    (ctx / "chat-01.txt").write_text("Verified facts")
    (ctx / "other.txt").write_text("x")
    base = tree / "old"
    base.mkdir()
    (base / "metrics.json").write_text(json.dumps({"n_results": 1}))
    s = server.Store(tree / "results", tree / "cases", tree / "vendor", context_dir=ctx, baseline_dir=base)
    assert s.context("chat-01") == "Verified facts"
    assert s.context("other") is None and s.context("../secret") is None
    assert s.metrics()["baseline"] == {"dir": str(base), "metrics": {"n_results": 1}}
    same = server.Store(tree / "results", tree / "cases", tree / "vendor", baseline_dir=tree / "results")
    assert same.metrics()["baseline"] is None
    assert server.Store(tree / "results", tree / "cases", tree / "vendor").context("chat-01") is None


def test_result_verdicts_get_signatures(tree, tmp_path):
    p = tmp_path / "sig.json"
    p.write_text(json.dumps(SIGS))
    r = _result("llm_only", 2, "SUCCESS")
    r["attempts"][0]["verdicts"] = [_verdict("call", "ChatLib", "chat", "method('ChatLib',chat,1,1)")]
    (tree / "results" / "llm_only" / "chat-01_2.json").write_text(json.dumps(r))
    s = server.Store(tree / "results", tree / "cases", tree / "vendor", signer=server.Signer(p))
    v = s.result("chat-01", "llm_only", "2")["attempts"][0]["verdicts"][0]
    assert v["signature"] == ["ChatLib.chat(text: Any?)"]


@pytest.mark.skipif(shutil.which("swipl") is None or shutil.which("node") is None, reason="butuh swipl dan node")
def test_real_checker_attaches_signatures():
    from kbs.kb import KnowledgeBase
    check = server.make_checker(KnowledgeBase(), server.Signer())
    out = check('register("command", () => {\n  ChatLib.chat("hi");\n}).setName("x");\n')
    sig = {v["usage"]["member"]: v["signature"] for v in out["verdicts"]}
    assert sig["chat"] and sig["chat"][0].startswith("ChatLib.chat(")
    assert sig["setName"] and sig["setName"][0].startswith("CommandTrigger.setName(")


def test_fact_text_reads_kb_facts():
    assert server.parse_fact("method('Action.Type',of,1,inf)") == ("method", ["Action.Type", "of", "1", "inf"])
    assert server.fact_text("method('Text',draw,1,3)") == "Text mendeklarasikan draw dengan 1–3 argumen"
    assert server.fact_text("removed_method('ChatLib',getChatMessage,none)").endswith("tanpa pengganti")
    assert server.fact_text("extends('A','B')") == "A mewarisi B"
    assert server.fact_text("weird") == "weird"


def _v(kind, owner, member, n, status, reason, rule, evidence=(), repl=None, htype=None):
    return {"usage": {"kind": kind, "owner": owner, "member": member, "arg_count": n, "line": 3},
            "status": status, "reason": reason, "rule": rule, "replacement": repl, "hallucination_type": htype,
            "evidence": [{"fact": f, "file": "src/A.kt", "line": 1} for f in evidence]}


def test_explain_arg_count_shows_rule_order_clause_and_conclusion():
    v = _v("call", "Text", "draw", 0, "UNSUPPORTED", "arg_count(1-3)", "R3", ["method('Text',draw,1,3)"],
           htype="invented")
    e = server.explain(v)
    assert e["query"] == "verdict(call('Text', 'draw', 0), Status, Reason, Pengganti, Aturan, Bukti)"
    states = {o["rule"]: o["state"] for o in e["order"]}
    assert [r for r, st in states.items() if st == "failed"] == ["R0", "R2", "R7", "R4", "R5", "R1"]
    assert states["R3"] == "fired" and states["R6"] == "skipped"
    assert "arg_count(Lo-Hi)" in e["clause"]["text"] and e["clause"]["line"] > 1
    assert "1–3 argumen" in e["conclusion"] and "0 argumen" in e["conclusion"]
    assert e["facts"][0]["text"] == "Text mendeklarasikan draw dengan 1–3 argumen"
    assert e["hallucination"].startswith("invented")


def test_explain_picks_clause_by_usage_kind_and_fallback():
    chain = server.explain(_v("chain", "chat", "setFoo", None, "UNSUPPORTED", "removed_method", "R2"))
    assert chain["clause"]["text"].startswith("rule(chain(")
    call = server.explain(_v("call", "ChatLib", "getChatMessage", 1, "UNSUPPORTED", "removed_method", "R2",
                             htype="outdated"))
    assert call["clause"]["text"].startswith("rule(call(") and call["hallucination"].startswith("outdated")
    fb = server.explain(_v("call", "X", "y", 0, "UNRESOLVED", "no_rule_applies", "R0"))
    assert {o["rule"]: o["state"] for o in fb["order"]}["R0*"] == "fired"
    assert fb["clause"]["text"].startswith("rule(_") and fb["hallucination"] is None
    r6 = server.explain(_v("call", "ChatLib", "nope", 0, "UNSUPPORTED", "unknown_member", "R6",
                           ["complete_owner('ChatLib')"]))
    assert "unknown_member" in r6["clause"]["text"] and "dunia tertutup" in r6["conclusion"]


def test_explain_status_follows_pipeline():
    bad = _v("call", "Text", "draw", 0, "UNSUPPORTED", "arg_count(1-3)", "R3")
    unres = _v("call", "ChatLib", "x", 0, "UNRESOLVED", "owner_incomplete", "R6'")
    assert server.explain_status({"syntax_ok": False, "verdicts": []}).startswith("FAILED")
    assert server.explain_status({"syntax_ok": True, "verdicts": [bad, unres]}).startswith("FAILED karena 1")
    assert server.explain_status({"syntax_ok": True, "verdicts": [unres]}).startswith("UNRESOLVED_API")
    assert server.explain_status({"syntax_ok": True, "verdicts": []}).startswith("SUCCESS")
