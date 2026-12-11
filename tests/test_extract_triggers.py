"""Test untuk scripts/extract_triggers.py (T12)."""

import importlib.util
import re
import sys

import pytest

from kbs.config import CTJS_DIR, ROOT

_spec = importlib.util.spec_from_file_location("extract_triggers", ROOT / "scripts" / "extract_triggers.py")
et = importlib.util.module_from_spec(_spec)
sys.modules["extract_triggers"] = et
_spec.loader.exec_module(et)

SNIPPET = """\
object Register {
    @JvmStatic
    fun register(triggerType: String, method: Any): Trigger {
        return RegularTrigger(method, customType)
    }

    /**
     * Available modifications:
     * - [ChatTrigger.setChatCriteria] Sets the chat criteria
     * - [Trigger.setPriority] Sets the priority
     */
    @JvmStatic
    fun registerChat(method: Any): Trigger {
        return ChatTrigger(method, TriggerType.CHAT)
    }

    @JvmStatic
    fun registerWorldLoad(method: Any): Trigger {
        return RegularTrigger(method, TriggerType.WORLD_LOAD)
    }

    @Deprecated("Use renderPreWorld", ReplaceWith("registerPreRenderWorld"))
    fun registerRenderWorld(method: Any) = registerPreRenderWorld(method)

    @JvmStatic
    fun registerPreRenderWorld(method: Any): Trigger {
        return EventTrigger(method, TriggerType.PRE_RENDER_WORLD)
    }
}
"""


def test_parse_triggers_lowercases_and_finds_class():
    got = {t.name: t for t in et.parse_triggers(SNIPPET)}
    assert set(got) == {"chat", "worldload", "renderworld", "prerenderworld"}
    assert got["chat"].cls == "ChatTrigger" and got["chat"].line == 14
    assert got["worldload"].cls == "RegularTrigger"


def test_generic_register_function_is_not_a_trigger():
    assert "" not in {t.name for t in et.parse_triggers(SNIPPET)}


def test_alias_resolves_to_target_class_and_cites_alias_line():
    got = {t.name: t for t in et.parse_triggers(SNIPPET)}
    assert got["renderworld"].cls == "EventTrigger"
    assert got["renderworld"].line == 23


def test_parse_modifiers():
    mods = et.parse_modifiers(SNIPPET)
    assert mods["chat"] == [("ChatTrigger", "setChatCriteria"), ("Trigger", "setPriority")]


needs_vendor = pytest.mark.skipif(not (CTJS_DIR / et.REGISTER_PATH).exists(), reason="vendor/ctjs belum ada")


@needs_vendor
def test_real_register_counts_and_known_entries():
    triggers = {t.name: t for t in et.parse_triggers((CTJS_DIR / et.REGISTER_PATH).read_text(encoding="utf-8"))}
    assert len(triggers) == 39  # 38 trigger bawaan + alias deprecated 'renderworld'
    assert triggers["chat"].cls == "ChatTrigger"
    assert triggers["actionbar"].cls == "ChatTrigger"
    assert triggers["step"].cls == "StepTrigger"
    assert triggers["playerinteract"].cls == "EventTrigger"
    assert triggers["packetsent"].cls == "PacketTrigger"
    assert triggers["renderworld"].cls == "RegularTrigger"
    assert "blockbreak" not in triggers and "hitblock" not in triggers


@needs_vendor
def test_every_documented_modifier_exists_in_trigger_class():
    assert et.check_modifiers() == []


@needs_vendor
def test_callback_arg_sources_quote_the_source_line():
    for ca in et.CALLBACK_ARGS:
        line = (CTJS_DIR / ca.file).read_text(encoding="utf-8").splitlines()[ca.line - 1]
        assert ca.needle in line, ca
    for name, file, ln, needle in et.EXTERNAL_TYPES:
        line = (CTJS_DIR / file).read_text(encoding="utf-8").splitlines()[ln - 1]
        assert needle in line, (name, file, ln)


@needs_vendor
def test_callback_args_refer_to_known_triggers():
    triggers = {t.name for t in et.parse_triggers((CTJS_DIR / et.REGISTER_PATH).read_text(encoding="utf-8"))}
    assert {ca.trigger for ca in et.CALLBACK_ARGS} <= triggers


@needs_vendor
def test_generated_file_is_up_to_date_and_has_sources():
    text = (ROOT / "kb" / "facts" / "triggers.pl").read_text(encoding="utf-8")
    assert text == et.generate()
    facts = re.findall(r"^((?:trigger|callback_arg|external_type)\(.+\))\.$", text, re.M)
    sources = re.findall(r"^source\(((?:trigger|callback_arg|external_type)\(.+\)), '", text, re.M)
    assert facts and sorted(facts) == sorted(sources)
    assert "external_type('GuiGraphicsExtractor')." in text
    for trig in ("renderoverlay", "guirender", "postguirender"):
        assert f"callback_arg({trig}, 0, ctx, 'GuiGraphicsExtractor')." in text


@needs_vendor
def test_numeric_indexes_are_not_quoted():
    text = (ROOT / "kb" / "facts" / "triggers.pl").read_text(encoding="utf-8")
    assert "callback_arg(messagesent, 1, event," in text
    assert not re.search(r"callback_arg\(\w+, '\d+'", text)
