"""Test pipeline tiga konfigurasi (T34) dengan MockBackend dan KB asli; gerbang G1."""

import json
import shutil

import pytest

from kbs import config
from kbs.llm import MockBackend
from kbs.pipeline import format_issue, node_check, run_case, save_result
from kbs.run import estimate_calls, load_cases, main
from kbs.verdict import ApiUsage, Evidence, Status, Verdict

pytestmark = pytest.mark.skipif(shutil.which("swipl") is None or shutil.which("node") is None,
                                reason="butuh swipl dan node")

CASE = {"id": "event-02", "category": "event_handling", "level": 1,
        "request": "Buat modul yang mencetak isi pesan setiap ada chat masuk",
        "required_apis": ["register:chat", "ChatLib.chat"], "forbidden_apis": ["ChatLib.getChatMessage"]}

GOOD = '```js\nregister("chat", (event) => {\n  ChatLib.chat(event.message.getUnformattedText());\n});\n```'
BAD = '```js\nregister("chat", (event) => {\n  ChatLib.chat(ChatLib.getChatMessage(event));\n});\n```'
SYNTAX = '```js\nregister("chat", (event) => {\n```'


@pytest.fixture(scope="module")
def kb():
    from kbs.kb import KnowledgeBase
    return KnowledgeBase()


def run(kb, tmp_path, cfg, replies, **kw):
    return run_case(CASE, cfg, 1, MockBackend(replies), kb, context_dir=tmp_path / "ctx", **kw)


def test_g1_all_configs_success(kb, tmp_path):
    for cfg in config.CONFIGS:
        res = run(kb, tmp_path, cfg, GOOD)
        assert res["final_status"] == "SUCCESS", (cfg, res["attempts"][0]["verdicts"])
        assert len(res["attempts"]) == 1
        path = save_result(res, tmp_path / "results")
        data = json.loads(path.read_text(encoding="utf-8"))
        assert set(data) >= {"case_id", "config", "run", "model", "temperature", "attempts",
                             "final_code", "final_status"}
        assert path.name == "event-02_1.json" and path.parent.name == cfg


def test_baselines_never_repair(kb, tmp_path):
    m = MockBackend([BAD, GOOD])
    res = run_case(CASE, "llm_context", 1, m, kb, context_dir=tmp_path / "ctx")
    assert res["final_status"] == "VALIDATION_FAILED" and len(m.calls) == 1
    v = [v for v in res["attempts"][0]["verdicts"] if v["status"] == "UNSUPPORTED"]
    assert v[0]["rule"] == "R2" and v[0]["hallucination_type"] == "outdated"


def test_llm_kbs_repairs_with_rule_and_source(kb, tmp_path):
    m = MockBackend([BAD, GOOD])
    res = run_case(CASE, "llm_kbs", 1, m, kb, context_dir=tmp_path / "ctx")
    assert res["final_status"] == "SUCCESS" and len(res["attempts"]) == 2
    repair = m.calls[1]["user"]
    assert "ChatLib.getChatMessage is removed (rule R2, docs/MIGRATION.md:154). Use: event.message" in repair
    assert "Your previous code" in repair and CASE["request"] in repair
    assert [c["tag"] for c in m.calls] == ["event-02/llm_kbs/run1/attempt0", "event-02/llm_kbs/run1/attempt1"]


def test_max_repairs_exceeded(kb, tmp_path):
    m = MockBackend([BAD])
    res = run_case(CASE, "llm_kbs", 1, m, kb, context_dir=tmp_path / "ctx")
    assert res["final_status"] == "MAX_REPAIRS_EXCEEDED"
    assert len(res["attempts"]) == 1 + config.MAX_REPAIRS


def test_syntax_error_triggers_repair(kb, tmp_path):
    m = MockBackend([SYNTAX, GOOD])
    res = run_case(CASE, "llm_kbs", 1, m, kb, context_dir=tmp_path / "ctx")
    assert res["attempts"][0]["syntax_ok"] is False
    assert "syntax error" in m.calls[1]["user"]
    assert res["final_status"] == "SUCCESS"
    assert run(kb, tmp_path, "llm_only", SYNTAX)["final_status"] == "VALIDATION_FAILED"


def test_context_identical_for_context_configs(kb, tmp_path):
    m1, m2, m0 = MockBackend(GOOD), MockBackend(GOOD), MockBackend(GOOD)
    run_case(CASE, "llm_context", 1, m1, kb, context_dir=tmp_path / "ctx")
    run_case(CASE, "llm_kbs", 1, m2, kb, context_dir=tmp_path / "ctx")
    run_case(CASE, "llm_only", 1, m0, kb, context_dir=tmp_path / "ctx")
    assert m1.calls[0]["user"] == m2.calls[0]["user"]
    assert "Verified ChatTriggers 3.x API facts:" in m1.calls[0]["user"]
    assert "Verified" not in m0.calls[0]["user"] and m0.calls[0]["user"] == CASE["request"]
    assert (tmp_path / "ctx" / "event-02.txt").exists()
    assert m0.calls[0]["system"] == m1.calls[0]["system"]


def test_custom_trigger_in_code(kb, tmp_path):
    code = '```js\nconst t = createCustomTrigger("myTick");\nregister("myTick", () => ChatLib.chat("x"));\n```'
    res = run(kb, tmp_path, "llm_kbs", code)
    assert res["final_status"] == "SUCCESS"
    from kbs.verdict import ApiUsage as U
    assert kb.check(U(kind="trigger", member="mytick")).status is Status.UNSUPPORTED  # sudah di-retract


def test_node_check_never_runs_code(tmp_path):
    marker = tmp_path / "ran.txt"
    ok, _ = node_check(f'require("fs").writeFileSync({json.dumps(str(marker))}, "x");')
    assert ok and not marker.exists()


def test_format_issue_r3():
    v = Verdict(ApiUsage(kind="call", owner="Renderer", member="drawString", arg_count=3, line=7),
                Status.UNSUPPORTED, "arg_count(4-6)", "R3",
                evidence=(Evidence("method('Renderer',drawString,4,6)",
                                   "src/main/kotlin/com/chattriggers/ctjs/api/render/Renderer.kt", 514),))
    assert format_issue(v) == "- line 7: Renderer.drawString expects 4–6 arguments, got 3 (rule R3, Renderer.kt:514)"


def test_cli_mock_and_paid_backend_guards(tmp_path, capsys):
    cases = tmp_path / "cases.jsonl"
    cases.write_text(json.dumps(CASE) + "\n", encoding="utf-8")
    assert load_cases(cases)[0]["id"] == "event-02"
    assert estimate_calls(32, list(config.CONFIGS), 3) == (288, 288 + 32 * 3 * config.MAX_REPAIRS)
    for backend in ("deepseek", "nanogpt"):
        out_dir = tmp_path / f"res_{backend}"
        rc = main(["--config", "all", "--cases", str(cases), "--runs", "1", "--backend", backend,
                   "--out", str(out_dir)])
        assert rc == 2 and not out_dir.exists()
        assert "--yes" in capsys.readouterr().out
