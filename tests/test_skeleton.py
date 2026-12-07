import shutil
import subprocess

import pytest

from kbs.config import KB_RULES, ROOT
from kbs.verdict import ApiUsage, Evidence, Status, Verdict


def test_verified_verdict_requires_evidence():
    usage = ApiUsage(kind="call", owner="ChatLib", member="chat", arg_count=1)
    with pytest.raises(ValueError):
        Verdict(usage=usage, status=Status.VERIFIED, reason="exists", rule="R1")


def test_unresolved_verdict_without_evidence_is_allowed():
    usage = ApiUsage(kind="call", owner="Java", member="type", arg_count=1)
    v = Verdict(usage=usage, status=Status.UNRESOLVED, reason="no_rule_applies", rule="R0")
    assert v.to_dict()["status"] == "UNRESOLVED"


def test_verdict_with_evidence_serializes():
    usage = ApiUsage(kind="class_ref", member="Tessellator")
    ev = Evidence(fact="removed_class('Tessellator', 'Renderer3d')", file="docs/MIGRATION.md", line=179)
    v = Verdict(usage=usage, status=Status.UNSUPPORTED, reason="removed_class",
                rule="R2", replacement="Renderer3d", evidence=(ev,))
    assert v.to_dict()["evidence"][0]["line"] == 179


@pytest.mark.skipif(shutil.which("swipl") is None, reason="SWI-Prolog not installed")
def test_rules_load_and_r2_fires():
    goal = ("verdict(class_ref('Tessellator'), S, _, R, Rule, _), "
            "format('~w ~w ~w', [S, R, Rule]), halt")
    out = subprocess.run(["swipl", "-q", "-g", goal, str(KB_RULES)],
                         cwd=ROOT, capture_output=True, text=True, check=True)
    assert out.stdout.strip() == "unsupported Renderer3d R2"


@pytest.mark.skipif(shutil.which("swipl") is None, reason="SWI-Prolog not installed")
def test_unknown_usage_falls_back_to_unresolved():
    # T20: dulu class_ref('SomethingElse'). Menurut R7 (rencana proyek bagian 6.1) global tak dikenal kini
    # UNSUPPORTED, jadi contoh diganti pemakaian yang memang tidak dicakup aturan mana pun.
    goal = "verdict(call('SomethingElse', foo, 0), S, _, _, _, _), write(S), halt"
    out = subprocess.run(["swipl", "-q", "-g", goal, str(KB_RULES)],
                         cwd=ROOT, capture_output=True, text=True, check=True)
    assert out.stdout.strip() == "unresolved"
