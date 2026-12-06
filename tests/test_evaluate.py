"""Test eval/evaluate.py (T60) dengan 3 file hasil palsu yang nilainya dihitung manual.

Kasus A (level 2): required register:chat + ChatLib.chat, forbidden ChatLib.getChatMessage.
  llm_only    : chat V, ChatLib.getChatMessage U(R2 outdated), ?.includes R(unknown_owner), ChatLib.chat V
                -> simbol CTJS diputus 3, U 1 -> rate 1/3; cakupan 3/3; task salah (forbidden); VALIDATION_FAILED
  llm_context : chat V, ChatLib.chat V, Renderer.foo R(owner_incomplete)
                -> rate 0/2; cakupan 2/3; task benar; UNRESOLVED_API
  llm_kbs     : attempt0 chat V, ChatLib.sendMsg U(R6 invented); attempt1 chat V, ChatLib.chat V
                -> akhir rate 0, first rate 1/2, komposisi first invented 1; task akhir benar, first salah;
                   perbaikan mean 1 max 1, fixed 1/1; SUCCESS
McNemar run 1: kbs vs only b=1 c=0 -> p = 2 * C(1,0)/2^1 = 1.0; kbs vs context b=0 c=0 -> 1.0
"""

import json
import sys
from pathlib import Path

import pytest

sys.path.insert(0, str(Path(__file__).resolve().parents[1] / "eval"))
import evaluate  # noqa: E402


def V(kind, owner, member, status, reason, rule, line=1, htype=None, argc=None):
    return {"usage": {"kind": kind, "owner": owner, "member": member, "arg_count": argc, "line": line},
            "status": status, "reason": reason, "rule": rule, "replacement": None, "evidence": [],
            "hallucination_type": htype}


TRIG = V("trigger", None, "chat", "VERIFIED", "builtin_trigger", "R4")
CHAT = V("call", "ChatLib", "chat", "VERIFIED", "member_found", "R1", argc=1)


def result(cfg, attempts, status):
    return {"case_id": "A", "config": cfg, "run": 1, "model": "fake", "temperature": 0,
            "attempts": [{"code": "", "syntax_ok": True, "verdicts": a} for a in attempts],
            "final_code": "", "final_status": status}


@pytest.fixture
def setup(tmp_path):
    res = tmp_path / "results"
    files = {
        "llm_only": result("llm_only", [[TRIG, V("call", "ChatLib", "getChatMessage", "UNSUPPORTED", "removed", "R2",
                                                   htype="outdated", argc=1),
                                         V("call", "?", "includes", "UNRESOLVED", "unknown_owner", "R0", argc=1),
                                         CHAT]], "VALIDATION_FAILED"),
        "llm_context": result("llm_context", [[TRIG, CHAT, V("call", "Renderer", "foo", "UNRESOLVED",
                                                             "owner_incomplete", "R6'", argc=0)]], "UNRESOLVED_API"),
        "llm_kbs": result("llm_kbs", [[TRIG, V("call", "ChatLib", "sendMsg", "UNSUPPORTED", "unknown_member", "R6",
                                               htype="invented", argc=1)],
                                      [TRIG, CHAT]], "SUCCESS"),
    }
    for cfg, r in files.items():
        (res / cfg).mkdir(parents=True)
        (res / cfg / "A_1.json").write_text(json.dumps(r), encoding="utf-8")
    cases = tmp_path / "cases"
    cases.mkdir()
    (cases / "x.jsonl").write_text(json.dumps({"id": "A", "level": 2, "required_apis": ["register:chat", "ChatLib.chat"],
                                               "forbidden_apis": ["ChatLib.getChatMessage"]}) + "\n", encoding="utf-8")
    return res, cases, tmp_path / "out"


def test_metrics_hand_computed(setup):
    res, cases, out = setup
    m = evaluate.run(res, cases, out, kb=None)
    c = m["configs"]
    assert c["llm_only"]["hallucination_rate"] == pytest.approx(1 / 3)
    assert c["llm_only"]["hallucination_rate_ci95"] == pytest.approx([1 / 3, 1 / 3])
    assert c["llm_only"]["coverage_by_level"] == {"2": 1.0}
    assert c["llm_only"]["task_accuracy_run1"] == 0.0
    assert c["llm_only"]["composition"]["outdated"] == {"count": 1, "share": 1.0}
    assert c["llm_only"]["rule_violations_per_run"]["R2"] == 1.0
    assert c["llm_only"]["final_status"]["VALIDATION_FAILED"] == 1

    assert c["llm_context"]["hallucination_rate"] == 0.0
    assert c["llm_context"]["coverage_by_level"]["2"] == pytest.approx(2 / 3)
    assert c["llm_context"]["task_accuracy_run1"] == 1.0
    assert c["llm_context"]["final_status"]["UNRESOLVED_API"] == 1

    assert c["llm_kbs"]["hallucination_rate"] == 0.0
    assert c["llm_kbs@first"]["hallucination_rate"] == 0.5
    assert c["llm_kbs@first"]["composition"]["invented"]["count"] == 1
    assert c["llm_kbs"]["task_accuracy_run1"] == 1.0 and c["llm_kbs@first"]["task_accuracy_run1"] == 0.0
    assert c["llm_kbs"]["repairs"] == {"mean": 1.0, "max": 1, "needed": 1, "fixed_share": 1.0}
    assert c["llm_kbs"]["consistency"] == 1.0

    mc = m["mcnemar_run1"]
    assert (mc["llm_kbs_vs_llm_only"]["kbs_only_correct"], mc["llm_kbs_vs_llm_only"]["base_only_correct"]) == (1, 0)
    assert mc["llm_kbs_vs_llm_only"]["p_value"] == 1.0
    assert mc["llm_kbs_vs_llm_context"]["p_value"] == 1.0

    assert (out / "metrics.json").exists()
    for t in ("summary", "rule_violations", "coverage_by_level", "final_status", "mcnemar_run1"):
        assert (out / "tables" / f"{t}.csv").exists()
    assert (out / "figures" / "hallucination_rate.png").exists()
    assert (out / "figures" / "final_status.png").exists()


def test_mcnemar_exact_values():
    assert evaluate.mcnemar_exact(0, 0) == 1.0
    # b=0, c=6: 2 * (1/64) = 0.03125
    assert evaluate.mcnemar_exact(0, 6) == pytest.approx(0.03125)
    # b=1, c=5: 2 * (1 + 6)/64 = 0.21875
    assert evaluate.mcnemar_exact(1, 5) == pytest.approx(0.21875)


def test_bootstrap_is_deterministic():
    counts = {"A": (1, 4), "B": (0, 4), "C": (2, 2)}
    a = evaluate.bootstrap_ci(counts, ["A", "B", "C"])
    assert a == evaluate.bootstrap_ci(counts, ["A", "B", "C"])
    assert 0 <= a[0] <= 3 / 10 <= a[1] <= 1
