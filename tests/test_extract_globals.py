"""Test untuk scripts/extract_globals.py (T10)."""

import importlib.util
import re
import sys
from pathlib import Path

import pytest

from kbs.config import CTJS_DIR, ROOT

_spec = importlib.util.spec_from_file_location("extract_globals", ROOT / "scripts" / "extract_globals.py")
eg = importlib.util.module_from_spec(_spec)
sys.modules["extract_globals"] = eg
_spec.loader.exec_module(eg)

SNIPPET = """\
(function(global) {
    global.Java = { type: getJavaType };
    global.setTimeout = function (func, delay) {};
    loadClass("java.util.ArrayList");
    loadClass("gg.essential.universal.UKeyboard", "Keyboard");
    loadClass("com.chattriggers.ctjs.api.message.ChatLib");
    loadClass("com.chattriggers.ctjs.api.commands.DynamicCommands", "Commands");
    //    loadClass("net.minecraft.util.Hand");
    loadClass("org.lwjgl.opengl.GL11");
    global[className] = Java.class(path);
    global.register = (type, method) => TriggerRegister.register(type, method);
    if (a === b) {}
})(this);
"""


def _by_name(entries):
    return {e.name: e for e in entries}


def test_parses_ctjs_class_and_alias():
    got = _by_name(eg.parse(SNIPPET))
    assert got["ChatLib"].kind == "class" and got["ChatLib"].line == 6
    assert got["Commands"].kind == "class" and got["Commands"].line == 7


def test_non_ctjs_classes_become_globals_not_classes():
    got = _by_name(eg.parse(SNIPPET))
    assert got["ArrayList"].kind == "global"
    assert got["Keyboard"].kind == "global"  # alias dipakai, bukan UKeyboard
    assert got["GL11"].kind == "global"
    assert "UKeyboard" not in got


def test_global_assignments():
    got = _by_name(eg.parse(SNIPPET))
    assert got["Java"].kind == "global" and got["Java"].line == 2
    assert got["setTimeout"].kind == "global"
    assert got["register"].kind == "global" and got["register"].line == 11


def test_commented_out_loadclass_is_ignored():
    assert "Hand" not in _by_name(eg.parse(SNIPPET))


def test_dynamic_assignment_and_comparison_ignored():
    names = {e.name for e in eg.parse(SNIPPET)}
    assert "className" not in names and "a" not in names


def test_render_has_source_for_every_fact():
    text = eg.render(eg.parse(SNIPPET))
    facts = re.findall(r"^(class|global)\((.+?)\)\.$", text, re.M)
    sources = re.findall(r"^source\((class|global)\((.+?)\), '(.+?)', (\d+)\)\.$", text, re.M)
    assert len(facts) == len(sources) == len(eg.parse(SNIPPET))
    assert all(f[:2] in {s[:2] for s in sources} for f in facts)


needs_vendor = pytest.mark.skipif(not (CTJS_DIR / eg.JS_PATH).exists(), reason="vendor/ctjs belum ada")


@needs_vendor
def test_real_file_known_entries():
    entries = _by_name(eg.parse((CTJS_DIR / eg.JS_PATH).read_text(encoding="utf-8")))
    for name in ("ChatLib", "Renderer", "Renderer3d", "TextComponent", "TriggerRegister", "Thread", "ChatTriggers"):
        assert entries[name].kind == "class", name
    for name in ("register", "cancel", "createCustomTrigger", "setTimeout", "print", "GL11", "Keyboard", "Priority"):
        assert entries[name].kind == "global", name
    assert "Tessellator" not in entries and "Message" not in entries


@needs_vendor
def test_real_file_every_source_line_mentions_the_name():
    lines = (CTJS_DIR / eg.JS_PATH).read_text(encoding="utf-8").splitlines()
    for e in eg.parse("\n".join(lines)):
        assert e.name in lines[e.line - 1] or e.fqcn.rsplit(".", 1)[-1] in lines[e.line - 1], e


@needs_vendor
def test_generated_file_is_up_to_date():
    generated = eg.render(eg.parse((CTJS_DIR / eg.JS_PATH).read_text(encoding="utf-8")))
    assert (ROOT / "kb" / "facts" / "globals.pl").read_text(encoding="utf-8") == generated
