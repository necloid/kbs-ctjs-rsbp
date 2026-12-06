"""Test extractor JS -> ApiUsage (T30 level 1, T31 level 2, T32 level 3)."""

import shutil

import pytest

from kbs.extractor import extract, extract_usages
from kbs.verdict import ApiUsage


class FakeOracle:
    """Pengganti KB untuk level 3 (tanpa Prolog)."""

    CALLBACK = {"chat": {"last": "ChatTrigger.Event"}, "renderentity": {0: "Entity"}}
    RETURNS = {("Player", "getHeldItem"): "Item", ("Item", "getType"): "ItemType",
               ("World", "getAllEntities"): None, ("Player", "lookingAt"): None,
               ("Settings", "skin"): "Settings.SkinWrapper", ("Settings", "getSkin"): "Settings.SkinWrapper"}

    def callback_types(self, trigger):
        return self.CALLBACK.get(trigger, {})

    def return_type(self, owner, member):
        return self.RETURNS.get((owner, member))


def kinds(usages):
    return [(u.kind, u.owner, u.member, u.arg_count, u.line) for u in usages]


# ------------------------------------------------------------------ level 1 (T30)

def test_register_trigger_lowercased():
    us = extract_usages('register("blockBreak", () => {});\n')
    assert ("trigger", None, "blockbreak", None, 1) in kinds(us)


def test_tessellator_trap_gives_class_ref_and_call():
    us = extract_usages('register("renderWorld", () => {\n  Tessellator.drawString("hi", 1, 2, 3);\n});\n')
    k = kinds(us)
    assert ("class_ref", None, "Tessellator", None, 2) in k
    assert ("call", "Tessellator", "drawString", 4, 2) in k


def test_declared_and_builtin_identifiers_are_not_class_refs():
    code = """
const x = 5; let y; var z = [];
function helper(a, {b, c}, ...rest) { return a + b + c + rest.length; }
class Foo {}
try { JSON.parse("{}"); } catch (err) { console.log(err); }
Math.floor(x); helper(1, {}, 2); new Foo();
"""
    refs = [u.member for u in extract_usages(code) if u.kind == "class_ref"]
    assert refs == []


def test_invented_global_and_java_access():
    code = 'const MC = Java.type("net.minecraft.client.Minecraft");\nPlayerUtils.getName();\nconst L = java.util.ArrayList;\n'
    k = kinds(extract_usages(code))
    assert ("java_access", None, "net.minecraft.client.Minecraft", None, 1) in k
    assert ("class_ref", None, "PlayerUtils", None, 2) in k
    assert ("call", "PlayerUtils", "getName", 0, 2) in k
    assert ("java_access", None, "java.util.ArrayList", None, 3) in k
    assert not any(u.member == "Java" or u.owner == "Java" for u in extract_usages(code))


def test_custom_triggers_collected():
    ex = extract('const t = createCustomTrigger("myLib:Seconds");\nregister("myLib:Seconds", () => {});\n')
    assert ex.custom_triggers == ["mylib:seconds"]
    assert ("trigger", None, "mylib:seconds", None, 2) in kinds(ex.usages)


def test_class_ref_counted_once_per_line():
    us = extract_usages("ChatLib.chat(ChatLib.addColor('x'));\n")
    assert [u.member for u in us if u.kind == "class_ref"] == ["ChatLib"]


# ------------------------------------------------------------------ level 2 (T31)

def test_arg_count_and_property_access():
    code = 'Renderer.drawString("hi", 5, 5);\nconst w = Renderer.screen;\n'
    k = kinds(extract_usages(code))
    assert ("call", "Renderer", "drawString", 3, 1) in k
    assert ("call", "Renderer", "screen", None, 2) in k


def test_chain_modifiers_multiple():
    code = 'register("chat", (e) => {})\n  .setCriteria("x")\n  .setDelay(20);\n'
    k = kinds(extract_usages(code))
    assert ("chain", "chat", "setCriteria", None, 2) in k
    assert ("chain", "chat", "setDelay", None, 3) in k


def test_chain_through_variable():
    k = kinds(extract_usages('const t = register("step", () => {});\nt.setDelay(2);\nt.unregister();\n'))
    assert ("chain", "step", "setDelay", None, 2) in k
    assert ("chain", "step", "unregister", None, 3) in k


def test_simple_alias():
    k = kinds(extract_usages("const R = Renderer;\nR.drawString(1, 2, 3, 4);\n"))
    assert ("call", "Renderer", "drawString", 4, 2) in k
    assert not any(u.kind == "class_ref" and u.member == "R" for u in extract_usages("const R = Renderer;\nR.x();\n"))


def test_literals_builtins_and_universal_members_skipped():
    code = 'const s = "abc"; s.length; [1,2].map(x => x); Math.max(1, 2);\nChatLib.toString();\n'
    us = extract_usages(code)
    assert not any(u.kind == "call" and u.member in ("length", "map", "max", "toString") for u in us)


# ------------------------------------------------------------------ level 3 (T32)

def test_callback_param_types_from_oracle():
    code = 'register("chat", (name, event) => {\n  event.message.getFormattedText();\n  name.trim();\n});\n'
    k = kinds(extract(code, FakeOracle()).usages)
    assert ("call", "ChatTrigger.Event", "message", None, 2) in k
    assert ("call", "?", "trim", 0, 3) in k  # tipe tidak diketahui -> owner '?'


def test_inherited_getpos_via_callback_param():
    # bagian 6.2 contoh 2: entity bertipe Entity (callback_arg) memanggil getPos()
    code = 'register("renderEntity", (entity) => {\n  const p = entity.getPos();\n});\n'
    k = kinds(extract(code, FakeOracle()).usages)
    assert ("call", "Entity", "getPos", 0, 2) in k


def test_return_types_and_chains():
    code = "const item = Player.getHeldItem();\nitem.getName();\nPlayer.getHeldItem().getType().getRegistryName();\n"
    k = kinds(extract(code, FakeOracle()).usages)
    assert ("call", "Item", "getName", 0, 2) in k
    assert ("call", "Item", "getType", 0, 3) in k
    assert ("call", "ItemType", "getRegistryName", 0, 3) in k


def test_new_expression_and_property_types():
    code = 'const t = new Text("hi");\nt.setScale(2);\nSettings.skin.isCapeEnabled();\n'
    k = kinds(extract(code, FakeOracle()).usages)
    assert ("class_ref", None, "Text", None, 1) in k
    assert ("call", "Text", "setScale", 1, 2) in k
    assert ("call", "Settings.SkinWrapper", "isCapeEnabled", 0, 3) in k


def test_reassigned_variable_is_unknown():
    code = "let item = Player.getHeldItem();\nitem = null;\nitem.getName();\n"
    k = kinds(extract(code, FakeOracle()).usages)
    assert ("call", "?", "getName", 0, 3) in k


def test_scopes_are_separate():
    code = ('register("chat", (event) => { event.message; });\n'
            'register("renderEntity", (event) => { event.getPos(); });\n')
    k = kinds(extract(code, FakeOracle()).usages)
    assert ("call", "ChatTrigger.Event", "message", None, 1) in k
    assert ("call", "Entity", "getPos", 0, 2) in k


def test_syntax_error_does_not_crash():
    us = extract_usages("ChatLib.chat(\n")
    assert isinstance(us, list)


@pytest.mark.skipif(shutil.which("swipl") is None, reason="SWI-Prolog tidak terpasang")
def test_end_to_end_with_real_kb():
    from kbs.kb import KnowledgeBase
    kb = KnowledgeBase()
    code = 'register("renderEntity", (entity, pt, ev) => {\n  entity.getPos();\n});\n'
    us = extract(code, kb).usages
    getpos = next(u for u in us if u.member == "getPos")
    v = kb.check(getpos)
    assert v.status.value == "VERIFIED"
    assert isinstance(getpos, ApiUsage)
