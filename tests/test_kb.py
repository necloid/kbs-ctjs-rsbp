"""Test jembatan Python <-> Prolog (T21) dengan KB asli (kb/facts)."""

import shutil

import pytest

from kbs.verdict import ApiUsage, Status

pytestmark = pytest.mark.skipif(shutil.which("swipl") is None, reason="SWI-Prolog tidak terpasang")

MIG = "docs/MIGRATION.md"
KT = "src/main/kotlin/com/chattriggers/ctjs/"


@pytest.fixture(scope="module")
def kb():
    from kbs.kb import KnowledgeBase
    return KnowledgeBase()


def ev(v):
    return [(e.fact, e.file, e.line) for e in v.evidence]


# --- 5 contoh pertama rencana proyek bagian 6.2 (DoD), ditambah contoh 6 dan 7

def test_example1_tessellator_removed(kb):
    v = kb.check(ApiUsage(kind="class_ref", member="Tessellator", line=3))
    assert (v.status, v.rule, v.reason, v.replacement) == (Status.UNSUPPORTED, "R2", "removed_class", "Renderer3d")
    assert ev(v) == [("removed_class('Tessellator','Renderer3d')", MIG, 179)]
    assert v.usage.line == 3


def test_example2_inherited_getpos(kb):
    v = kb.check(ApiUsage(kind="call", owner="LivingEntity", member="getPos", arg_count=0))
    assert (v.status, v.rule) == (Status.VERIFIED, "R1")
    assert ev(v) == [
        ("extends('LivingEntity','Entity')", KT + "api/entity/LivingEntity.kt", 11),
        ("method('Entity',getPos,0,0)", KT + "api/entity/Entity.kt", 26),
    ]


def test_example3_blockbreak_removed(kb):
    v = kb.check(ApiUsage(kind="trigger", member="blockBreak"))
    assert (v.status, v.rule, v.replacement) == (Status.UNSUPPORTED, "R2", "playerinteract")
    assert ev(v) == [("removed_trigger(blockbreak,playerinteract)", MIG, 74)]


def test_example4_drawstring_arg_count(kb):
    v = kb.check(ApiUsage(kind="call", owner="Renderer", member="drawString", arg_count=3))
    assert (v.status, v.rule, v.reason) == (Status.UNSUPPORTED, "R3", "arg_count(4-6)")
    assert ev(v) == [("method('Renderer',drawString,4,6)", KT + "api/render/Renderer.kt", 514)]


def test_example5_chain_modifiers(kb):
    bad = kb.check(ApiUsage(kind="chain", owner="chat", member="setDelay"))
    assert (bad.status, bad.rule) == (Status.UNSUPPORTED, "R5")
    good = kb.check(ApiUsage(kind="chain", owner="chat", member="setCriteria"))
    assert (good.status, good.rule) == (Status.VERIFIED, "R5")
    assert ("method('ChatTrigger',setCriteria,1,1)", KT + "api/triggers/ChatTrigger.kt", 76) in ev(good)


def test_example6_java_type_unresolved(kb):
    v = kb.check(ApiUsage(kind="java_access", member="net.minecraft.client.Minecraft"))
    assert (v.status, v.rule, v.evidence) == (Status.UNRESOLVED, "R0", ())


def test_example7_invented_global(kb):
    v = kb.check(ApiUsage(kind="class_ref", member="PlayerUtils"))
    assert (v.status, v.rule, v.reason) == (Status.UNSUPPORTED, "R7", "unknown_global")
    assert ev(v)[0][1].endswith("moduleProvidedLibs.js")


def test_property_access_and_unknown_owner(kb):
    v = kb.check(ApiUsage(kind="call", owner="Player", member="x", arg_count=None))
    assert v.status is Status.VERIFIED
    v = kb.check(ApiUsage(kind="call", owner=None, member="foo", arg_count=0))
    assert (v.status, v.rule) == (Status.UNRESOLVED, "R0")


def test_hallucination_type(kb):
    assert kb.hallucination_type(ApiUsage(kind="class_ref", member="Tessellator")) == "outdated"
    assert kb.hallucination_type(ApiUsage(kind="class_ref", member="PlayerUtils")) == "invented"
    assert kb.hallucination_type(ApiUsage(kind="call", owner="ChatLib", member="chat", arg_count=1)) is None


def test_custom_triggers(kb):
    u = ApiUsage(kind="trigger", member="myLib:Seconds", line=2)
    assert kb.check(u).status is Status.UNSUPPORTED
    kb.assert_custom_triggers(["myLib:Seconds"])
    try:
        v = kb.check(u)
        assert (v.status, v.rule, v.reason) == (Status.VERIFIED, "R4", "custom_trigger")
        assert v.evidence[0].file == "<code>"
        c = kb.check(ApiUsage(kind="chain", owner="myLib:Seconds", member="setPriority"))
        assert c.status is Status.VERIFIED
    finally:
        kb.retract_custom_triggers()
    assert kb.check(u).status is Status.UNSUPPORTED


def test_atoms_with_quotes_are_escaped(kb):
    v = kb.check(ApiUsage(kind="class_ref", member="It's"))
    assert v.status is Status.UNSUPPORTED


def test_context_for(kb):
    text = kb.context_for(["ChatLib", "chat", "Tessellator"])
    lines = text.splitlines()
    assert lines[0] == "Verified ChatTriggers 3.x API facts:"
    assert "- class ChatLib" in lines
    assert "  chat(text: Any?)" in lines
    edit_lines = [l for l in lines if l.startswith("  editChat(")]
    assert len(edit_lines) == 5 and any("vararg replacements: Any" in l for l in edit_lines)
    assert any(l.startswith('- trigger "chat"') for l in lines)
    assert "  .setChatCriteria(chatCriteria: Any): ChatTrigger" in lines
    assert "  .setPriority(priority: Priority): Trigger" in lines
    assert "- REMOVED ChatLib.getChatMessage() -> use event.message" in lines
    assert "- REMOVED class Tessellator -> use Renderer3d" in lines
    assert text == kb.context_for(["Tessellator", "chat", "ChatLib"])  # deterministik, urutan input tak berpengaruh


def test_context_shows_how_to_register_a_trigger(kb):
    text = kb.context_for(["chat"])
    lines = text.splitlines()
    assert 'register("<trigger name>", callback)' in text
    assert any(l.startswith('- trigger "chat"') for l in lines)
    assert not any(l.startswith("  .register(") for l in lines)  # bukan cara mendaftarkan trigger baru
    assert "  .setCriteria(chatCriteria: Any): ChatTrigger" in lines


def test_context_shows_drawstring_signature(kb):
    text = kb.context_for(["Renderer", "renderoverlay"])
    assert "  drawString(ctx: GuiGraphicsExtractor, text: String, x: Float, y: Float, color?: Long, shadow?: Boolean)" in text
    assert '- trigger "renderoverlay" (RegularTrigger): callback args [0] GuiGraphicsExtractor' in text


def test_render_callback_ctx_resolves_to_external_type_and_is_unresolved(kb):
    from kbs.extractor import extract
    from kbs.pipeline import evaluate_code, _status

    assert kb.callback_types("renderoverlay") == {0: "GuiGraphicsExtractor"}
    assert "callback args [0] GuiGraphicsExtractor" in kb.context_for(["renderoverlay"])
    bad_code = 'register("renderoverlay", (ctx) => { ctx.drawString("Halo", 10, 5, Renderer.WHITE); });'
    ex = extract(bad_code, kb)
    call_draw = next(u for u in ex.usages if u.kind == "call" and u.member == "drawString")
    assert call_draw.owner == "GuiGraphicsExtractor"
    v = kb.check(call_draw)
    assert (v.status, v.rule, v.reason) == (Status.UNRESOLVED, "R0", "no_rule_applies")
    assert _status(evaluate_code(bad_code, kb)) == "UNRESOLVED_API"
