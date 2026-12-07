"""Test aturan R0-R7 (T20) dan final_replacement/hallucination_type (T22) di kb/rules.pl.

Memakai fakta fixture tests/fixtures/rules_facts.pl (env KBS_FACTS), bukan KB asli.
Semua query dijalankan dalam satu proses swipl agar cepat.
"""

import os
import shutil
import subprocess

import pytest

from kbs.config import KB_RULES, ROOT

FIXTURE = ROOT / "tests" / "fixtures" / "rules_facts.pl"

pytestmark = pytest.mark.skipif(shutil.which("swipl") is None, reason="SWI-Prolog tidak terpasang")

# (usage, status, rule, reason, replacement) ; None = tidak dicek
CASES = [
    # R0: Java / owner tak diketahui / global non-CTJS / fallback
    ("java_access('net.minecraft.client.Minecraft')", "unresolved", "R0", "java_access", "none"),
    ("call('?', foo, 0)", "unresolved", "R0", "unknown_owner", "none"),
    ("call('ArrayList', add, 1)", "unresolved", "R0", "external_global", "none"),
    ("chain(nosuchtrigger, setDelay)", "unresolved", "R0", "no_rule_applies", "none"),
    # R2: dihapus / berganti nama (+ rantai pengganti)
    ("class_ref('Renderer3d')", "verified", "R7", "known_class", "none"),
    ("class_ref('Tessellator')", "unsupported", "R2", "removed_class", "'Renderer3d'"),
    ("call('Tessellator', drawString, 3)", "unsupported", "R2", "removed_class", "'Renderer3d'"),
    ("class_ref('OldA')", "unsupported", "R2", "removed_class", "'NewC'"),
    ("class_ref('GoneClass')", "unsupported", "R2", "removed_class", "none"),
    ("call('ChatLib', getChatMessage, 0)", "unsupported", "R2", "removed_method", "'event.message'"),
    ("call('PlayerMP', getRider, 0)", "unsupported", "R2", "removed_method", "getRiders"),  # lewat pewarisan
    ("call('Entity', oldName, 0)", "unsupported", "R2", "removed_method", "getPos"),
    ("trigger(blockBreak)", "unsupported", "R2", "removed_trigger", "playerinteract"),
    ("trigger(oldtrig)", "unsupported", "R2", "removed_trigger", "step"),
    ("trigger(renderHand)", "unsupported", "R2", "removed_trigger", "none"),
    ("chain(packetReceived, setPacketClass)", "unsupported", "R2", "removed_method", "setFilteredClass"),
    # R7: identifier global
    ("class_ref('PlayerUtils')", "unsupported", "R7", "unknown_global", "none"),
    ("class_ref('ChatTrigger')", "unsupported", "R7", "unknown_global", "none"),
    ("class_ref('ChatLib')", "verified", "R7", "known_class", "none"),
    ("class_ref('Java')", "verified", "R7", "known_global", "none"),
    # R4: trigger
    ("trigger(chat)", "verified", "R4", "builtin_trigger", "none"),
    ("trigger('PlayerInteract')", "verified", "R4", "builtin_trigger", "none"),
    ("trigger('myLib:Seconds')", "verified", "R4", "custom_trigger", "none"),
    ("trigger(chatReceived)", "unsupported", "R4", "unknown_trigger", "none"),
    # R5: modifier berantai
    ("chain(chat, setCriteria)", "verified", "R5", "modifier_found", "none"),
    ("chain(step, setPriority)", "verified", "R5", "modifier_found", "none"),   # dari superkelas Trigger
    ("chain('myLib:Seconds', setPriority)", "verified", "R5", "modifier_found", "none"),
    ("chain(chat, setDelay)", "unsupported", "R5", "unknown_modifier", "none"),
    # R1: member ada (termasuk multi-hop)
    ("call('ChatLib', chat, 1)", "verified", "R1", "member_found", "none"),
    ("call('PlayerMP', getPos, 0)", "verified", "R1", "member_found", "none"),  # 2 langkah extends
    ("call('ChatLib', editChat, 5)", "verified", "R1", "member_found", "none"),  # vararg
    ("call('Item', getName, '?')", "verified", "R1", "member_found", "none"),    # jumlah argumen tak diketahui
    ("call('Item', getName, none)", "verified", "R1", "member_found", "none"),   # akses properti N.p
    # R3: jumlah argumen
    ("call('Renderer', drawString, 3)", "unsupported", "R3", "arg_count(4-6)", "none"),
    ("call('ChatLib', chat, 0)", "unsupported", "R3", "arg_count(1-1)", "none"),
    ("call('ChatLib', editChat, 0)", "unsupported", "R3", "arg_count(1-inf)", "none"),
    ("call('Renderer', drawString, 6)", "verified", "R1", "member_found", "none"),
    # R6: member tak dikenal pada owner lengkap
    ("call('ChatLib', getChatLine, 0)", "unsupported", "R6", "unknown_member", "none"),
    ("call('LivingEntity', fly, 0)", "unsupported", "R6", "unknown_member", "none"),
    ("call('PlayerMP', fly, 0)", "unresolved", "R6'", "owner_incomplete", "none"),   # PlayerMP tidak complete
    ("call('Item', fly, 0)", "unresolved", "R6'", "owner_incomplete", "none"),       # parent Base tidak complete
    ("call('Renderer', fly, 0)", "unresolved", "R6'", "owner_incomplete", "none"),
]

PREAMBLE = "assertz(custom_trigger('mylib:seconds'))"


def run_goals(goals: list[str]) -> list[str]:
    body = ", ".join(
        rf"\+ \+ (({g}) -> true ; format('FAIL~n'))" for g in goals  # isolasi binding antar goal
    )
    env = dict(os.environ, KBS_FACTS=str(FIXTURE))
    out = subprocess.run(["swipl", "-q", "-g", f"{PREAMBLE}, {body}, halt", "-t", "halt(1)", str(KB_RULES)],
                         cwd=ROOT, env=env, capture_output=True, text=True, timeout=60)
    assert out.returncode == 0, out.stderr
    return out.stdout.splitlines()


@pytest.fixture(scope="module")
def results():
    goals = [
        f"verdict({u}, S, R, Rp, Rule, Ev), format('~q|~q|~q|~w|~q~n', [S, R, Rp, Rule, Ev])"
        for u, *_ in CASES
    ]
    lines = run_goals(goals)
    assert len(lines) == len(CASES), lines
    return dict(zip((c[0] for c in CASES), lines))


@pytest.mark.parametrize("usage, status, rule, reason, repl", CASES, ids=[c[0] for c in CASES])
def test_verdict(results, usage, status, rule, reason, repl):
    s, r, rp, ru, ev = results[usage].split("|", 4)
    assert (s, ru) == (status, rule)
    assert r == reason
    assert rp == repl
    if status != "unresolved":
        assert ev not in ("[]", ""), "putusan verified/unsupported wajib punya bukti"
    else:
        assert ev == "[]"


# Kasus negatif per aturan: pemakaian yang mirip, tetapi aturan itu TIDAK boleh berlaku.
NEGATIVES = {
    "R0": "call('ChatLib', chat, 1)",              # owner dikenal -> bukan R0
    "R1": "call('ChatLib', getChatLine, 0)",       # member tidak ada
    "R2": "class_ref('Renderer3d')",               # pengganti tidak dianggap dihapus
    "R3": "call('Renderer', drawString, 6)",       # jumlah argumen dalam rentang
    "R4": "trigger(blockBreak)",                   # trigger dihapus -> R2, bukan R4
    "R5": "chain(nosuchtrigger, setDelay)",        # trigger tak dikenal -> tidak ada kelas untuk dicek
    "R6": "call('PlayerMP', fly, 0)",              # owner tidak complete
    "R7": "class_ref('Tessellator')",              # dihapus -> R2 lebih dulu
}


def test_every_rule_has_two_positive_and_one_negative(results):
    for rule in ("R0", "R1", "R2", "R3", "R4", "R5", "R6", "R7"):
        positives = [c for c in CASES if c[2] == rule]
        assert len(positives) >= 2, rule
        neg = NEGATIVES[rule]
        line = results.get(neg) or run_goals(
            [f"verdict({neg}, S, R, Rp, Rule, Ev), format('~q|~q|~q|~w|~q~n', [S, R, Rp, Rule, Ev])"])[0]
        assert line.split("|")[3] != rule, (rule, neg, line)


def test_evidence_contents(results):
    assert "extends('PlayerMP','LivingEntity')" in results["call('PlayerMP', getPos, 0)"]
    assert "extends('LivingEntity','Entity')" in results["call('PlayerMP', getPos, 0)"]
    assert "method('Entity',getPos,0,0)" in results["call('PlayerMP', getPos, 0)"]
    assert "removed_class('OldB','NewC')" in results["class_ref('OldA')"]  # seluruh rantai jadi bukti
    assert "closed_world(globals)" in results["class_ref('PlayerUtils')"]
    assert "closed_world(triggers)" in results["trigger(chatReceived)"]
    assert "complete_owner('LivingEntity')" in results["call('LivingEntity', fly, 0)"]
    assert "complete_owner('Entity')" in results["call('LivingEntity', fly, 0)"]


def test_verdict_is_deterministic():
    lines = run_goals(["aggregate_all(count, verdict(call('ChatLib', chat, 1), _, _, _, _, _), N), "
                       "format('~w~n', [N])"])
    assert lines == ["1"]


# --- T22: final_replacement/3 dan hallucination_type/2

def test_final_replacement_two_steps_and_cycle():
    lines = run_goals([
        "final_replacement(class, 'OldA', F1), format('~q~n', [F1])",
        "final_replacement(trigger, oldtrig, F2), format('~q~n', [F2])",
        "final_replacement(method('Entity'), oldName, F3), format('~q~n', [F3])",
        "final_replacement(class, 'CycX', F4), format('~q~n', [F4])",
        "final_replacement(class, 'Renderer3d', F5), format('~q~n', [F5])",
    ])
    assert lines[:3] == ["'NewC'", "step", "getPos"]
    assert lines[3] in ("'CycX'", "'CycY'")  # berhenti, tidak loop
    assert lines[4] == "'Renderer3d'"         # bukan simbol yang dihapus: dirinya sendiri


def test_cycle_verdict_terminates():
    lines = run_goals(["verdict(class_ref('CycX'), S, R, Rp, Rule, _), format('~q ~q ~q~n', [S, R, Rule])"])
    assert lines == ["unsupported removed_class 'R2'"]


def test_hallucination_type():
    lines = run_goals([
        "hallucination_type(class_ref('Tessellator'), T1), format('~q~n', [T1])",
        "hallucination_type(trigger(blockbreak), T2), format('~q~n', [T2])",
        "hallucination_type(class_ref('PlayerUtils'), T3), format('~q~n', [T3])",
        "hallucination_type(call('Renderer', drawString, 3), T4), format('~q~n', [T4])",
        "(hallucination_type(call('ChatLib', chat, 1), _) -> format('yes~n') ; format('no~n'))",
        "(hallucination_type(call('PlayerMP', fly, 0), _) -> format('yes~n') ; format('no~n'))",
    ])
    assert lines == ["outdated", "outdated", "invented", "invented", "no", "no"]
