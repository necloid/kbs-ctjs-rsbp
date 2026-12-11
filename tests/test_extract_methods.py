"""Test untuk scripts/extract_methods.py (T11)."""

import importlib.util
import json
import re
import sys

import pytest

from kbs.config import CTJS_DIR, ROOT

_spec = importlib.util.spec_from_file_location("extract_methods", ROOT / "scripts" / "extract_methods.py")
em = importlib.util.module_from_spec(_spec)
sys.modules["extract_methods"] = em
_spec.loader.exec_module(em)

INF = None

SNIPPET = """\
package com.chattriggers.ctjs.api.demo

import net.minecraft.world.entity.Entity as MCEntity
import com.chattriggers.ctjs.api.other.Widget

object Util {
    @JvmStatic
    @JvmOverloads
    fun draw(text: String, x: Float, y: Float = 0f, shadow: Boolean = false) {}

    @JvmStatic
    fun noOverloads(a: Int, b: Int = 2) {}

    @JvmStatic
    fun many(first: Any, vararg rest: Any) {}

    fun notStatic() {}

    @JvmStatic
    private fun hidden() {}

    @JvmStatic
    internal fun alsoHidden() {}

    @JvmStatic
    val ready: Boolean = true

    @JvmStatic
    var count: Int = 0

    @JvmStatic
    fun getThing(): Base = Base()

    const val LIMIT = 3
}

open class Base(val name: String, private val secret: Int) {
    var isOn: Boolean = false
    var label: String = ""
        private set

    fun chain() = apply { }
    fun widget(): Widget? = null
    fun alias() = chain()
    fun String.ext(n: Int) = n
    fun overloaded(a: Int) {}
    fun overloaded(a: Int, b: Int, c: Int) {}
    internal open fun hook() {}

    enum class Mode { A, B }

    class Event(@JvmField val message: Base) : Base("e", 0)

    companion object {
        @JvmStatic
        fun create(): Base = Base("x", 1)

        fun companionOnly() {}
    }
}

class Child(mc: MCEntity) : Base("c", 0) {
    fun extra() {}
    override fun hook() {}
}
"""


@pytest.fixture(scope="module")
def parsed():
    return em.parse_source(SNIPPET, "src/main/kotlin/com/chattriggers/ctjs/api/demo/Demo.kt")


def cls(parsed, name):
    return next(c for c in parsed.classes if c.kotlin_name == name)


def members(c):
    return {m.name: m for m in c.members}


def test_object_only_static_members(parsed):
    m = members(cls(parsed, "Util"))
    assert "notStatic" not in m  # tidak bisa diakses lewat global (NativeJavaClass)
    assert "hidden" not in m and "alsoHidden" not in m
    assert "INSTANCE" in m and m["INSTANCE"].kind == "field"


def test_jvm_overloads_vs_plain_defaults(parsed):
    m = members(cls(parsed, "Util"))
    assert (m["draw"].min, m["draw"].max) == (2, 4)
    assert m["draw"].line == 9  # baris `fun draw(`, bukan anotasi
    assert (m["noOverloads"].min, m["noOverloads"].max) == (2, 2)


def test_vararg(parsed):
    m = members(cls(parsed, "Util"))
    assert (m["many"].min, m["many"].max) == (1, INF)


def test_property_getters_setters(parsed):
    m = members(cls(parsed, "Util"))
    assert (m["getReady"].min, m["getReady"].max) == (0, 0)
    assert "setReady" not in m
    assert (m["setCount"].min, m["setCount"].max) == (1, 1)
    assert m["LIMIT"].kind == "field"


def test_class_members_and_bean_properties():
    p = em.parse_source(SNIPPET, "src/main/kotlin/com/chattriggers/ctjs/api/demo/Demo.kt")
    kb = em.build_owners([p], roots={"com.chattriggers.ctjs.api.demo.Base": "Base"})
    base = kb["Base"]
    m = {x.name: x for x in base.methods}
    assert "getName" in m and "name" in m  # Kotlin val -> getter + akses properti (aturan bean Rhino)
    assert "getSecret" not in m
    assert "isOn" in m and "setOn" in m and "on" in m
    assert "getLabel" in m and "setLabel" not in m
    assert (m["ext"].min, m["ext"].max) == (2, 2)  # receiver extension = parameter pertama di JVM
    assert (m["overloaded"].min, m["overloaded"].max) == (1, 3)
    assert "create" in m  # @JvmStatic di companion -> static di kelas luar
    assert "companionOnly" not in m
    assert "Companion" in m
    assert "Mode" in m and "Event" in m  # kelas bersarang diakses sebagai member


def test_returns_inference():
    p = em.parse_source(SNIPPET, "src/main/kotlin/com/chattriggers/ctjs/api/demo/Demo.kt")
    widget = em.parse_source(
        "package com.chattriggers.ctjs.api.other\n\nclass Widget {\n}\n",
        "src/main/kotlin/com/chattriggers/ctjs/api/other/Widget.kt",
    )
    kb = em.build_owners([p, widget], roots={"com.chattriggers.ctjs.api.demo.Base": "Base",
                                             "com.chattriggers.ctjs.api.demo.Util": "Util"})
    rets = {(o.name, r.member): r.type for o in kb.values() for r in o.returns}
    assert rets[("Base", "chain")] == "Base"
    assert rets[("Base", "alias")] == "Base"
    assert rets[("Base", "widget")] == "Widget"
    assert rets[("Util", "getThing")] == "Base"
    assert rets[("Util", "thing")] == "Base"
    assert rets[("Base.Event", "message")] == "Base"
    assert "Widget" in kb  # tipe kembalian CTJS ikut diekstrak


def test_extends_and_nested_owners():
    p = em.parse_source(SNIPPET, "src/main/kotlin/com/chattriggers/ctjs/api/demo/Demo.kt")
    kb = em.build_owners([p], roots={"com.chattriggers.ctjs.api.demo.Child": "Child"})
    assert [e.parent for e in kb["Child"].extends] == ["Base"]
    assert [e.parent for e in kb["Base.Event"].extends] == ["Base"]
    assert "Base.Mode" in kb
    assert "hook" not in {m.name for m in kb["Child"].methods}  # override mewarisi visibilitas internal
    mode = {m.name for m in kb["Base.Mode"].methods}
    assert {"A", "B", "values", "valueOf", "getEntries", "entries"} <= mode  # Kotlin 2.x: entries
    assert kb["Child"].complete and kb["Base"].complete
    assert not kb["Base.Mode"].complete  # enum: member java.lang.Enum tidak diekstrak


def test_external_supertype_not_complete():
    src = "package com.chattriggers.ctjs.api.demo\n\nclass Ext : java.util.ArrayList<Int>() {\n    fun a() {}\n}\n"
    p = em.parse_source(src, "src/main/kotlin/com/chattriggers/ctjs/api/demo/Ext.kt")
    kb = em.build_owners([p], roots={"com.chattriggers.ctjs.api.demo.Ext": "Ext"})
    assert not kb["Ext"].complete
    assert kb["Ext"].extends == []


def test_import_shadows_own_class_name():
    # Toast.kt: `import net.minecraft...toasts.Toast` lalu `class Toast(...) : Toast`
    src = ("package com.chattriggers.ctjs.api.render\n\nimport net.minecraft.toasts.Toast\n\n"
           "class Toast(x: Int) : Toast {\n    fun show() {}\n}\n")
    p = em.parse_source(src, "src/main/kotlin/com/chattriggers/ctjs/api/render/Toast.kt")
    kb = em.build_owners([p], roots={"com.chattriggers.ctjs.api.render.Toast": "Toast"})
    assert kb["Toast"].extends == []
    assert kb["Toast"].external_supers == ["Toast"]
    assert not kb["Toast"].complete


def test_prolog_atom():
    assert em.atom("drawString") == "drawString"
    assert em.atom("INSTANCE") == "'INSTANCE'"
    assert em.atom("ChatTrigger.Event") == "'ChatTrigger.Event'"


# --- KB asli (vendor/ctjs) ---

needs_ctjs = pytest.mark.skipif(not (CTJS_DIR / "src").exists(), reason="vendor/ctjs belum di-fetch")


@pytest.fixture(scope="module")
def facts():
    return em.generate()


@needs_ctjs
def test_examples_from_project_md(facts):
    kt = "src/main/kotlin/com/chattriggers/ctjs/api/"
    expected = [
        ("method('Renderer', drawString, 4, 6)", kt + "render/Renderer.kt", 514),
        ("extends('LivingEntity', 'Entity')", kt + "entity/LivingEntity.kt", 11),
        ("method('Entity', getPos, 0, 0)", kt + "entity/Entity.kt", 26),
        ("method('StepTrigger', setDelay, 1, 1)", kt + "triggers/StepTrigger.kt", 28),
        ("method('ChatTrigger', setCriteria, 1, 1)", kt + "triggers/ChatTrigger.kt", 76),
        ("method('ChatLib', chat, 1, 1)", kt + "message/ChatLib.kt", 31),
        ("extends('ChatTrigger.Event', 'CancellableEvent')", kt + "triggers/ChatTrigger.kt", None),
        ("method('ChatTrigger.Event', message, 0, 0)", kt + "triggers/ChatTrigger.kt", None),
    ]
    for fact, file, line in expected:
        assert f"\n{fact}.\n" in facts, fact
        m = re.search(re.escape(f"source({fact}, '{file}', ") + r"(\d+)\)\.", facts)
        assert m, f"source untuk {fact}"
        if line is not None:
            assert int(m.group(1)) == line, fact


@needs_ctjs
def test_every_fact_has_source_pointing_to_declaration(facts):
    lines = facts.splitlines()
    for i, ln in enumerate(lines):
        if ln and not ln.startswith(("%", "source(")):
            fact = ln.rstrip(".")
            nxt = lines[i + 1]
            m = re.fullmatch(re.escape(f"source({fact}, '") + r"([^']+)', (\d+)\)\.", nxt)
            assert m, f"{fact} tanpa source"
            text = (CTJS_DIR / m.group(1)).read_text(encoding="utf-8").splitlines()
            assert 1 <= int(m.group(2)) <= len(text), nxt


@needs_ctjs
def test_all_exposed_classes_and_trigger_classes_have_owners(facts):
    for name in ("ChatLib", "Player", "Renderer", "Item", "World", "Commands", "TriggerRegister",
                 "Trigger", "ChatTrigger", "StepTrigger", "RegularTrigger", "CancellableEvent"):
        # RegularTrigger dkk. tidak punya member publik sendiri; owner tetap ada lewat extends
        assert re.search(rf"\n(method|extends)\({re.escape(em.atom(name))}, ", facts), name


@needs_ctjs
def test_signatures_cover_all_methods_with_valid_sources(facts):
    sigs_path = ROOT / "kb" / "signatures.json"
    assert sigs_path.exists()
    assert sigs_path.read_text(encoding="utf-8") == em.generate_signatures()
    sigs = json.loads(sigs_path.read_text(encoding="utf-8"))
    methods = re.findall(r"^method\(([^,]+), ([^,]+), \d+, (?:\d+|inf)\)\.$", facts, re.M)
    assert methods
    line_cache: dict[str, int] = {}
    for raw_owner, raw_member in methods:
        owner = raw_owner.strip("'")
        member = raw_member.strip("'")
        entries = sigs.get(owner, {}).get(member)
        assert entries, f"signature hilang untuk {owner}.{member}"
        for e in entries:
            f = e["file"]
            if f not in line_cache:
                line_cache[f] = len((CTJS_DIR / f).read_text(encoding="utf-8").splitlines())
            assert 1 <= e["line"] <= line_cache[f], (owner, member, e)
    ds = sigs["Renderer"]["drawString"][0]
    assert [(p["name"], p["type"], p["optional"]) for p in ds["params"]] == [
        ("ctx", "GuiGraphicsExtractor", False),
        ("text", "String", False),
        ("x", "Float", False),
        ("y", "Float", False),
        ("color", "Long", True),
        ("shadow", "Boolean", True),
    ]


@needs_ctjs
def test_trigger_chain_modifiers(facts):
    # R5: modifier milik superkelas Trigger dan bukan milik ChatTrigger
    assert "\nextends('ChatTrigger', 'Trigger').\n" in facts
    assert "\nmethod('Trigger', setPriority, 1, 1).\n" in facts
    assert "\nmethod('ChatTrigger', setDelay," not in facts


@needs_ctjs
def test_generated_file_is_up_to_date(facts):
    assert (ROOT / "kb" / "facts" / "methods.pl").read_text(encoding="utf-8") == facts
