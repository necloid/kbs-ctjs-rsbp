#!/usr/bin/env python3
"""T11: ekstrak method/4, extends/2, returns/3, complete_owner/1 ke kb/facts/methods.pl.

Sumber: source Kotlin di vendor/ctjs (diparse dengan tree-sitter-kotlin). `api/ctjs.api` di repo
CTJS TIDAK dipakai sebagai sumber karena basi (apiValidation dimatikan; 26 file API berubah
setelah dump terakhir); dump hanya dipakai sebagai pembanding lewat --compare-api.

Owner yang diekstrak:
  - 61 kelas `class/1` (dari loadClass di moduleProvidedLibs.js; nama owner = nama JS/alias),
  - kelas trigger dari kb/facts/triggers.pl (ChatTrigger, StepTrigger, ...),
  - lalu ditutup (closure) atas: kelas bersarang publik (`'Luar.Dalam'`), supertipe CTJS, dan
    tipe kembalian yang berada di paket com.chattriggers.ctjs.api.

Pemetaan Kotlin -> member yang terlihat dari JS (Rhino):
  - `object X` diekspos sebagai kelas Java (NativeJavaClass), jadi hanya member static yang
    terlihat: fungsi/properti @JvmStatic, `const val`, @JvmField, field INSTANCE.
  - `class X`: semua member publik instance + member companion yang @JvmStatic/const/@JvmField
    + field `Companion`.
  - private/protected/internal dilewati (internal di JVM bernama `x$ctjs`).
  - Jumlah argumen per overload JVM: @JvmOverloads -> [n - jumlah default, n]; tanpa
    @JvmOverloads parameter default TIDAK opsional dari JS -> [n, n]; vararg -> [n-1, inf];
    fungsi extension -> receiver dihitung sebagai parameter pertama. Overload digabung:
    Min = minimum, Max = maksimum.
  - Properti `val x` -> `getX` (0..0), `var x` -> juga `setX` (1..1) kecuali `private set`;
    nama `isX` -> getter `isX`. Setiap getter tanpa argumen bernama getX/isX (dari properti
    maupun `fun getX()`) juga menghasilkan akses properti `x` (aturan bean Rhino), dicatat sebagai
    method(C, x, 0, 0) dengan sumber baris getter-nya.
  - Kelas bersarang publik dicatat sebagai member kelas luar (method(Luar, 'Dalam', 0, 0)) plus
    returns(Luar, 'Dalam', 'Luar.Dalam'); entri enum dicatat sebagai member enum-nya.
  - Konstruktor tidak dicatat (kontrak tidak punya fakta untuk `new X(...)`).

returns/3 hanya ditulis jika tipe kembalian (eksplisit, atau inferensi sederhana: `= apply {}`,
`= this`, `= KelasCtjs(...)`, `= fungsiLainDiKelasIni(...)`) adalah owner CTJS dan semua
overload sepakat.

complete_owner/1 hanya untuk owner yang: bukan enum, tidak punya supertipe non-CTJS (kecuali
interface pada `object`), semua parent-nya juga complete, dan tidak punya member yang gagal
diproses. Member bawaan JVM (`toString`, `equals`, `hashCode`, `getClass`, ...) tidak dicatat;
lihat catatan di kb/README.md.

Pemakaian: python scripts/extract_methods.py [--check] [--compare-api]
"""

from __future__ import annotations

import argparse
import json
import re
import subprocess
import sys
from dataclasses import dataclass, field
from pathlib import Path

import tree_sitter as ts
import tree_sitter_kotlin as tsk

ROOT = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(ROOT / "src"))
from kbs.config import CTJS_DIR  # noqa: E402

KOTLIN_ROOT = "src/main/kotlin/"
CTJS_PKG = "com.chattriggers.ctjs."
API_PKG = "com.chattriggers.ctjs.api."
JS_PATH = "src/main/resources/assets/ctjs/js/moduleProvidedLibs.js"
OUT_PATH = ROOT / "kb" / "facts" / "methods.pl"
OUT_SIGNATURES = ROOT / "kb" / "signatures.json"
TRIGGERS_PL = ROOT / "kb" / "facts" / "triggers.pl"

LOAD_CLASS = re.compile(r'^\s*loadClass\(\s*"([\w.]+)"\s*(?:,\s*"(\w+)"\s*)?\)\s*;')
TRIGGER_FACT = re.compile(r"^trigger\(\w+, '(\w+)'\)\.$")

_PARSER = ts.Parser(ts.Language(tsk.language()))
TYPE_NODES = {"user_type", "nullable_type", "function_type", "parenthesized_type", "dynamic"}
# Supertipe Kotlin/JVM yang tidak menambah member di luar member Object.
NEUTRAL_SUPERS = {"Any", "kotlin.Any"}


# ---------------------------------------------------------------- model hasil parse

@dataclass(frozen=True)
class Param:
    name: str
    type: str | None
    optional: bool = False
    vararg: bool = False


@dataclass
class Member:
    name: str
    min: int
    max: int | None  # None = inf (vararg)
    line: int
    kind: str  # method | property | field | nested
    static: bool
    ret_raw: str | None = None  # teks tipe/ekspresi, diresolusi belakangan
    ret_hint: str | None = None  # "this" | "call:<nama>" | "ctor:<Nama>"
    override: bool = False  # `override` tanpa visibilitas eksplisit: ikut visibilitas induk
    params: tuple[Param, ...] = ()


@dataclass
class ClassDecl:
    fqn: str
    kotlin_name: str  # "Outer.Inner"
    kind: str  # class | object | interface | enum
    path: str
    line: int
    supers: list[tuple[str, bool]] = field(default_factory=list)  # (teks tipe, is_superclass_call)
    members: list[Member] = field(default_factory=list)
    nested: list[str] = field(default_factory=list)  # fqn kelas bersarang publik
    issues: list[str] = field(default_factory=list)
    is_data: bool = False
    hidden: set[str] = field(default_factory=set)  # nama member yang dideklarasikan non-publik


@dataclass
class ParsedFile:
    path: str
    package: str
    imports: dict[str, str]  # nama/alias -> fqn
    classes: list[ClassDecl]


def _text(src: bytes, n) -> str:
    return src[n.start_byte:n.end_byte].decode("utf-8")


def _line(n) -> int:
    return n.start_point[0] + 1


def _child(n, typ):
    return next((c for c in n.children if c.type == typ), None)


def _modifiers(src: bytes, n) -> str:
    m = _child(n, "modifiers")
    return _text(src, m) if m else ""


def _visible(mods: str) -> bool:
    return not re.search(r"\b(private|protected|internal)\b", mods)


def _has_ann(mods: str, name: str) -> bool:
    return re.search(rf"@{name}\b", mods) is not None


def _cap(name: str) -> str:
    return name[:1].upper() + name[1:]


def _getter_name(prop: str) -> str:
    # Kotlin: properti bernama isX (huruf berikutnya kapital) memakai getter isX dan setter setX.
    if re.fullmatch(r"is[A-Z]\w*", prop):
        return prop
    return "get" + _cap(prop)


def _setter_name(prop: str) -> str:
    if re.fullmatch(r"is[A-Z]\w*", prop):
        return "set" + prop[2:]
    return "set" + _cap(prop)


def _expr_hint(src: bytes, expr) -> tuple[str | None, str | None]:
    """Inferensi tipe sederhana dari ekspresi body/initializer -> (ret_raw, ret_hint)."""
    if expr is None:
        return None, None
    if expr.type == "this_expression":
        return None, "this"
    if expr.type == "call_expression":
        callee = expr.children[0]
        if callee.type == "identifier":
            name = _text(src, callee)
            if name == "apply":
                return None, "this"
            if name[:1].isupper():
                return None, f"ctor:{name}"
            return None, f"call:{name}"
    return None, None


def _type_text(src: bytes, n) -> str:
    return re.sub(r"\s+", " ", _text(src, n)).strip()


def _fun_body_expr(fn):
    body = _child(fn, "function_body")
    if body is None:
        return None
    named = [c for c in body.named_children if c.type not in ("line_comment", "block_comment")]
    # `= expr` (tanpa block)
    if named and named[0].type != "block":
        return named[0]
    return None


def _is_override(mods: str) -> bool:
    return re.search(r"\boverride\b", mods) is not None and not re.search(r"\bpublic\b", mods)


def _parse_function(src: bytes, fn, static: bool, issues: list[str], hidden: set[str] | None = None) -> Member | None:
    mods = _modifiers(src, fn)
    if not _visible(mods):
        if hidden is not None and (ident := _child(fn, "identifier")):
            hidden.add(_text(src, ident))
        return None
    name_node = None
    receiver_type: str | None = None
    for c in fn.named_children:
        if c.type in TYPE_NODES and name_node is None:
            receiver_type = _type_text(src, c)
        if c.type == "identifier":
            name_node = c
            break
    if name_node is None:
        issues.append(f"fungsi tanpa nama di baris {_line(fn)}")
        return None
    name = _text(src, name_node)
    params = _child(fn, "function_value_parameters")
    raw_params: list[list] = []
    if receiver_type is not None:
        raw_params.append(["receiver", receiver_type, False, False])
    n = n_default = 0
    vararg = False
    next_vararg = False
    cur_param: list | None = None
    for c in params.named_children if params else []:
        if c.type == "parameter":
            n += 1
            ident = _child(c, "identifier")
            pname = _text(src, ident) if ident else f"arg{n}"
            tnode = next((ch for ch in c.named_children if ch.type in TYPE_NODES), None)
            ptype = _type_text(src, tnode) if tnode else None
            cur_param = [pname, ptype, False, next_vararg]
            raw_params.append(cur_param)
            next_vararg = False
        elif c.type == "parameter_modifiers":
            if "vararg" in _text(src, c):
                vararg = True
                next_vararg = True
        elif c.type in ("line_comment", "block_comment"):
            continue
        else:
            if cur_param is not None:  # ekspresi setelah parameter = nilai default
                n_default += 1
                cur_param[2] = True
                cur_param = None
    if receiver_type is not None:
        n += 1
    jvm_overloads = _has_ann(mods, "JvmOverloads")
    if vararg:
        lo, hi = n - 1, None
    elif jvm_overloads:
        lo, hi = n - n_default, n
    else:
        lo, hi = n, n
    parsed_params = tuple(
        Param(pname, ptype, optional=has_def and jvm_overloads, vararg=is_vararg)
        for pname, ptype, has_def, is_vararg in raw_params
    )
    ret_raw = ret_hint = None
    after_params = False
    for c in fn.named_children:
        if c is params:
            after_params = True
        elif after_params and c.type in TYPE_NODES:
            ret_raw = _type_text(src, c)
            break
        elif c.type == "function_body":
            break
    if ret_raw is None:
        _, ret_hint = _expr_hint(src, _fun_body_expr(fn))
    return Member(name, lo, hi, _line(name_node), "method", static, ret_raw, ret_hint,
                  _is_override(mods), parsed_params)


def _property_members(src: bytes, name: str, line: int, mods: str, is_var: bool, type_raw: str | None,
                      hint: str | None, setter_private: bool, static: bool, force_field: bool) -> list[Member]:
    if force_field or _has_ann(mods, "JvmField") or re.search(r"\bconst\b", mods):
        return [Member(name, 0, 0, line, "field", static, type_raw, hint)]
    out = [Member(_getter_name(name), 0, 0, line, "method", static, type_raw, hint)]
    if is_var and not setter_private:
        out.append(Member(_setter_name(name), 1, 1, line, "method", static,
                          params=(Param(name, type_raw),)))
    if is_var and re.search(r"\blateinit\b", mods):
        # lateinit: backing field ikut publik dengan visibilitas properti
        out.append(Member(name, 0, 0, line, "field", static, type_raw, hint))
    return out


def _parse_property(src: bytes, prop, static_ctx: bool | None, issues: list[str],
                    hidden: set[str] | None = None) -> list[Member]:
    mods = _modifiers(src, prop)
    var = _child(prop, "variable_declaration")
    if not _visible(mods):
        if hidden is not None and var is not None and (ident := _child(var, "identifier")):
            name = _text(src, ident)
            hidden |= {name, _getter_name(name), _setter_name(name)}
        return []
    if var is None:
        issues.append(f"properti tak terbaca di baris {_line(prop)}")
        return []
    ident = _child(var, "identifier")
    name = _text(src, ident)
    type_node = next((c for c in var.named_children if c.type in TYPE_NODES), None)
    type_raw = _type_text(src, type_node) if type_node else None
    hint = None
    if type_raw is None:
        getter = _child(prop, "getter")
        expr = None
        if getter is not None:
            expr = _fun_body_expr(getter)
        else:
            after = False
            for c in prop.named_children:
                if c is var:
                    after = True
                elif after and c.type not in ("getter", "setter", "property_delegate"):
                    expr = c
                    break
        _, hint = _expr_hint(src, expr)
    is_var = any(c.type == "var" for c in prop.children)
    setter = _child(prop, "setter")
    setter_private = setter is not None and not _visible(_modifiers(src, setter))
    if static_ctx is None:  # di object/companion: static hanya jika @JvmStatic/const/@JvmField/lateinit
        if not (_has_ann(mods, "JvmStatic") or _has_ann(mods, "JvmField") or re.search(r"\b(const|lateinit)\b", mods)):
            return []
        if re.search(r"\blateinit\b", mods) and not _has_ann(mods, "JvmStatic"):
            return [Member(name, 0, 0, _line(ident), "field", True, type_raw, hint)]
        static = True
    else:
        static = static_ctx
    out = _property_members(src, name, _line(ident), mods, is_var, type_raw, hint, setter_private, static, False)
    for m in out:
        m.override = _is_override(mods)
    return out


def _parse_class(src: bytes, node, path: str, package: str, outer: ClassDecl | None,
                 out: list[ClassDecl]) -> ClassDecl | None:
    mods = _modifiers(src, node)
    if not _visible(mods):
        return None
    if node.type == "companion_object":
        return None  # ditangani oleh kelas luar
    ident = _child(node, "identifier")
    name = _text(src, ident)
    kotlin_name = f"{outer.kotlin_name}.{name}" if outer else name
    fqn = f"{outer.fqn}.{name}" if outer else f"{package}.{name}"
    if node.type == "object_declaration":
        kind = "object"
    elif re.search(r"\benum\b", mods):
        kind = "enum"
    elif any(c.type == "interface" for c in node.children):
        kind = "interface"
    else:
        kind = "class"
    decl = ClassDecl(fqn, kotlin_name, kind, path, _line(ident), is_data=bool(re.search(r"\bdata\b", mods)))
    out.append(decl)

    deleg = _child(node, "delegation_specifiers")
    for spec in deleg.named_children if deleg else []:
        inv = _child(spec, "constructor_invocation")
        t = _child(inv, "user_type") if inv else next((c for c in spec.named_children if c.type in TYPE_NODES), None)
        if t is not None:
            raw = re.sub(r"<.*", "", _text(src, t)).strip()
            decl.supers.append((raw, inv is not None))

    obj_like = kind == "object"
    if obj_like:
        decl.members.append(Member("INSTANCE", 0, 0, decl.line, "field", True, None, "this"))

    # parameter konstruktor primer: val/var -> properti instance
    ctor = _child(node, "primary_constructor")
    cparams = _child(ctor, "class_parameters") if ctor else None
    data_props: list[tuple[str, str | None]] = []
    for cp in cparams.named_children if cparams else []:
        if cp.type != "class_parameter":
            continue
        kw = next((c.type for c in cp.children if c.type in ("val", "var")), None)
        if kw is None:
            continue
        cmods = _modifiers(src, cp)
        cid = _child(cp, "identifier")
        cname = _text(src, cid)
        ctype = next((c for c in cp.named_children if c.type in TYPE_NODES), None)
        ctype_str = _type_text(src, ctype) if ctype else None
        data_props.append((cname, ctype_str))
        if not _visible(cmods):
            continue
        decl.members += _property_members(src, cname, _line(cid), cmods, kw == "var",
                                          ctype_str, None, False, False, False)
    if decl.is_data:
        for i, _ in enumerate(data_props, start=1):
            decl.members.append(Member(f"component{i}", 0, 0, decl.line, "method", False))
        decl.members.append(Member("copy", len(data_props), len(data_props), decl.line, "method", False, None,
                                   "this", params=tuple(Param(n, t) for n, t in data_props)))

    body = _child(node, "class_body") or _child(node, "enum_class_body")
    if kind == "enum":
        decl.members.append(Member("values", 0, 0, decl.line, "method", True))
        decl.members.append(Member("valueOf", 1, 1, decl.line, "method", True, None, "this",
                                   params=(Param("value", "String"),)))
        decl.members.append(Member("getEntries", 0, 0, decl.line, "method", True))  # Kotlin >= 1.9
    for c in body.named_children if body else []:
        if c.type == "enum_entry":
            eid = _child(c, "identifier")
            decl.members.append(Member(_text(src, eid), 0, 0, _line(eid), "field", True, None, "this"))
        elif c.type == "function_declaration":
            fmods = _modifiers(src, c)
            if obj_like and not _has_ann(fmods, "JvmStatic"):
                continue
            if m := _parse_function(src, c, obj_like, decl.issues, decl.hidden):
                decl.members.append(m)
        elif c.type == "property_declaration":
            decl.members += _parse_property(src, c, None if obj_like else False, decl.issues, decl.hidden)
        elif c.type == "companion_object":
            if not _visible(_modifiers(src, c)):
                continue
            cid = _child(c, "identifier")
            cname = _text(src, cid) if cid else "Companion"
            decl.members.append(Member(cname, 0, 0, _line(c), "field", True))
            cbody = _child(c, "class_body")
            for cc in cbody.named_children if cbody else []:
                if cc.type == "function_declaration":
                    if _has_ann(_modifiers(src, cc), "JvmStatic"):
                        if m := _parse_function(src, cc, True, decl.issues):
                            decl.members.append(m)
                elif cc.type == "property_declaration":
                    decl.members += _parse_property(src, cc, None, decl.issues)
        elif c.type in ("class_declaration", "object_declaration"):
            inner = _parse_class(src, c, path, package, decl, out)
            if inner is not None:
                decl.nested.append(inner.fqn)
                decl.members.append(Member(inner.kotlin_name.rsplit(".", 1)[1], 0, 0, inner.line, "nested",
                                           True, inner.kotlin_name.rsplit(".", 1)[1]))
        elif c.type in ("secondary_constructor", "anonymous_initializer", "line_comment", "block_comment",
                        "type_alias"):
            continue
        else:
            decl.issues.append(f"node {c.type} tidak dikenal di baris {_line(c)}")
    return decl


# tree-sitter-kotlin gagal mem-parse fungsi yang namanya soft keyword (mis. `fun suspend()` di
# WrappedThread.kt). Nama diganti sementara dengan placeholder sepanjang sama (offset/baris tetap),
# lalu dikembalikan.
SOFT_KEYWORD_NAMES = {"suspend": "suspen_"}


def parse_source(text: str, path: str) -> ParsedFile:
    for kw, ph in SOFT_KEYWORD_NAMES.items():
        text = re.sub(rf"\bfun {kw}\(", f"fun {ph}(", text)
    src = text.encode("utf-8")
    tree = _PARSER.parse(src)
    package = ""
    imports: dict[str, str] = {}
    classes: list[ClassDecl] = []
    for n in tree.root_node.named_children:
        if n.type == "package_header":
            package = _text(src, _child(n, "qualified_identifier"))
        elif n.type == "import":
            qi = _child(n, "qualified_identifier")
            if qi is None:
                continue
            fqn = _text(src, qi)
            raw = _text(src, n)
            if raw.rstrip().endswith("*"):
                continue
            alias = re.search(r"\bas\s+(\w+)\s*$", raw)
            imports[alias.group(1) if alias else fqn.rsplit(".", 1)[-1]] = fqn
        elif n.type in ("class_declaration", "object_declaration"):
            _parse_class(src, n, path, package, None, classes)
    undo = {ph: kw for kw, ph in SOFT_KEYWORD_NAMES.items()}
    for c in classes:
        for m in c.members:
            m.name = undo.get(m.name, m.name)
        if tree.root_node.has_error:
            c.issues.append("file gagal diparse penuh oleh tree-sitter-kotlin")
    return ParsedFile(path, package, imports, classes)


# ---------------------------------------------------------------- owner + fakta

@dataclass(frozen=True)
class MethodFact:
    name: str
    min: int
    max: int | None
    line: int


@dataclass(frozen=True)
class ExtendsFact:
    parent: str
    line: int


@dataclass(frozen=True)
class ReturnsFact:
    member: str
    type: str
    line: int


@dataclass
class Owner:
    name: str
    decl: ClassDecl
    methods: list[MethodFact] = field(default_factory=list)
    extends: list[ExtendsFact] = field(default_factory=list)
    returns: list[ReturnsFact] = field(default_factory=list)
    external_supers: list[str] = field(default_factory=list)
    complete: bool = False
    signatures: dict[str, list[dict]] = field(default_factory=dict)


def _bean_name(getter: str) -> str | None:
    """Nama properti bean Rhino untuk getter tanpa argumen (getX/isX), atau None."""
    m = re.fullmatch(r"(?:get|is)([A-Z]\w*)", getter)
    if not m:
        return None
    rest = m.group(1)
    if len(rest) > 1 and rest[1].isupper():
        return rest  # mis. getURL -> URL (java.beans.Introspector.decapitalize)
    return rest[0].lower() + rest[1:]


def build_owners(files: list[ParsedFile], roots: dict[str, str]) -> dict[str, Owner]:
    """roots: fqn -> nama owner (nama JS). Mengembalikan owner yang sudah ditutup atas
    kelas bersarang, supertipe CTJS, dan tipe kembalian API."""
    decls: dict[str, ClassDecl] = {}
    file_of: dict[str, ParsedFile] = {}
    for f in files:
        for c in f.classes:
            decls[c.fqn] = c
            file_of[c.fqn] = f

    def resolve(raw: str, scope_fqn: str) -> str | None:
        raw = re.sub(r"<.*", "", raw).rstrip("?").strip()
        if raw.startswith("("):
            return None
        head, _, tail = raw.partition(".")
        f = file_of[scope_fqn]
        # Urutan: kelas bersarang di scope -> import eksplisit -> nama kelas ini/kelas luar ->
        # paket yang sama. Import mengalahkan nama kelas sendiri (Toast.kt: `class Toast : Toast`).
        base = None
        scope = scope_fqn
        while scope in decls:
            if f"{scope}.{head}" in decls:
                base = f"{scope}.{head}"
                break
            scope = scope.rsplit(".", 1)[0]
        if base is None and head in f.imports:
            base = f.imports[head]
        scope = scope_fqn
        while base is None and scope in decls:
            if scope.rsplit(".", 1)[1] == head:
                base = scope
            scope = scope.rsplit(".", 1)[0]
        if base is None and f"{f.package}.{head}" in decls:
            base = f"{f.package}.{head}"
        if base is None and "." in raw and raw in decls:
            return raw
        if base is None:
            return None
        full = f"{base}.{tail}" if tail else base
        return full if full in decls else None

    names: dict[str, str] = {}

    def owner_name(fqn: str) -> str:
        if fqn in names:
            return names[fqn]
        d = decls[fqn]
        if fqn in roots:
            names[fqn] = roots[fqn]
        elif "." in d.kotlin_name:  # kelas bersarang: nama owner luar + ".Dalam"
            outer, inner = fqn.rsplit(".", 1)
            names[fqn] = f"{owner_name(outer)}.{inner}"
        else:
            names[fqn] = d.kotlin_name
        return names[fqn]

    # closure
    todo = [f for f in roots if f in decls]
    missing = [f for f in roots if f not in decls]
    if missing:
        raise ValueError(f"kelas root tidak ditemukan di source: {missing}")
    included: list[str] = []
    seen: set[str] = set()
    while todo:
        fqn = todo.pop(0)
        if fqn in seen:
            continue
        seen.add(fqn)
        included.append(fqn)
        d = decls[fqn]
        todo += d.nested
        for raw, _ in d.supers:
            r = resolve(raw, fqn)
            if r and r.startswith(CTJS_PKG) and d.kind != "object":
                todo.append(r)
        for m in d.members:
            if m.ret_raw:
                r = resolve(m.ret_raw, fqn)
                if r and r.startswith(API_PKG):
                    todo.append(r)
            if m.ret_hint and m.ret_hint.startswith("ctor:"):
                r = resolve(m.ret_hint[5:], fqn)
                if r and r.startswith(API_PKG):
                    todo.append(r)

    owners: dict[str, Owner] = {}
    for fqn in included:
        name = owner_name(fqn)
        if name in owners:
            raise ValueError(f"nama owner ganda: {name} ({owners[name].decl.fqn} vs {fqn})")
        owners[name] = Owner(name, decls[fqn])
    fqn_owner = {o.decl.fqn: o.name for o in owners.values()}

    for o in owners.values():
        d = o.decl
        # extends
        for raw, is_call in d.supers:
            r = resolve(raw, d.fqn)
            if r in fqn_owner:
                if d.kind == "object":
                    # member instance parent tidak terlihat lewat NativeJavaClass
                    continue
                o.extends.append(ExtendsFact(fqn_owner[r], d.line))
            elif raw not in NEUTRAL_SUPERS:
                if d.kind == "object" and not is_call:
                    continue  # interface pada object: tidak menambah member static
                o.external_supers.append(raw)

        def hidden_in_parents(name: str, fqn: str, depth: int = 0) -> bool:
            for raw, _ in decls[fqn].supers:
                r = resolve(raw, fqn)
                if r is None or depth > 10:
                    continue
                pd = decls[r]
                if name in pd.hidden and not any(m.name == name for m in pd.members):
                    return True
                if hidden_in_parents(name, r, depth + 1):
                    return True
            return False

        d.members = [m for m in d.members if not (m.override and hidden_in_parents(m.name, d.fqn))]

        by_name_fun = {}
        for m in d.members:
            by_name_fun.setdefault(m.name, []).append(m)

        def ret_of(m: Member, depth: int = 0) -> str | None:
            if m.ret_raw:
                r = resolve(m.ret_raw, d.fqn)
                return fqn_owner.get(r) if r else None
            if m.ret_hint == "this":
                return o.name
            if m.ret_hint and m.ret_hint.startswith("ctor:"):
                r = resolve(m.ret_hint[5:], d.fqn)
                return fqn_owner.get(r) if r else None
            if m.ret_hint and m.ret_hint.startswith("call:") and depth < 3:
                cands = by_name_fun.get(m.ret_hint[5:], [])
                rs = {ret_of(c, depth + 1) for c in cands}
                return rs.pop() if len(rs) == 1 else None
            return None

        grouped: dict[str, list[Member]] = {}
        for m in d.members:
            grouped.setdefault(m.name, []).append(m)
        # akses properti bean Rhino
        for name, ms in list(grouped.items()):
            if any(m.kind == "method" and m.min == 0 for m in ms):
                bean = _bean_name(name)
                if bean and bean not in grouped:
                    g = min((m for m in ms if m.min == 0), key=lambda m: m.line)
                    grouped[bean] = [Member(bean, 0, 0, g.line, "property", g.static, g.ret_raw, g.ret_hint)]
        for name in sorted(grouped):
            ms = grouped[name]
            lo = min(m.min for m in ms)
            hi = None if any(m.max is None for m in ms) else max(m.max for m in ms)
            line = min(m.line for m in ms)
            o.methods.append(MethodFact(name, lo, hi, line))
            if any(m.kind == "nested" for m in ms):
                nested_fqn = f"{d.fqn}.{name}"
                ret_t = fqn_owner.get(nested_fqn)
                o.signatures[name] = [{
                    "kind": "nested",
                    "params": [],
                    "return_type": ret_t,
                    "file": d.path,
                    "line": min(m.line for m in ms),
                }]
                if ret_t:
                    o.returns.append(ReturnsFact(name, ret_t, line))
                continue
            o.signatures[name] = [{
                "kind": m.kind,
                "params": [{"name": p.name, "type": p.type, "optional": p.optional, "vararg": p.vararg}
                           for p in m.params],
                "return_type": m.ret_raw or ret_of(m),
                "file": d.path,
                "line": m.line,
            } for m in sorted(ms, key=lambda m: (m.line, m.min))]
            rets = {ret_of(m) for m in ms}
            if len(rets) == 1 and (t := rets.pop()):
                o.returns.append(ReturnsFact(name, t, line))

    # complete_owner: titik tetap atas parent
    changed = True
    for o in owners.values():
        o.complete = o.decl.kind != "enum" and not o.decl.issues and not o.external_supers
    while changed:
        changed = False
        for o in owners.values():
            if o.complete and not all(owners[e.parent].complete for e in o.extends):
                o.complete = False
                changed = True
    return owners


# ---------------------------------------------------------------- KB asli

def atom(s: str) -> str:
    return s if re.fullmatch(r"[a-z]\w*", s) else f"'{s}'"


def _num(v: int | None) -> str:
    return "inf" if v is None else str(v)


def load_roots() -> dict[str, str]:
    roots: dict[str, str] = {}
    text = (CTJS_DIR / JS_PATH).read_text(encoding="utf-8")
    for line in text.splitlines():
        if line.lstrip().startswith("//"):
            continue
        if m := LOAD_CLASS.match(line):
            fqcn, alias = m.group(1), m.group(2)
            if fqcn.startswith("com.chattriggers."):
                roots[fqcn] = alias or fqcn.rsplit(".", 1)[-1]
    return roots


def load_files() -> list[ParsedFile]:
    base = CTJS_DIR / KOTLIN_ROOT / "com" / "chattriggers" / "ctjs"
    out = []
    for p in sorted(base.rglob("*.kt")):
        rel = p.relative_to(CTJS_DIR).as_posix()
        out.append(parse_source(p.read_text(encoding="utf-8"), rel))
    return out


def trigger_class_roots(files: list[ParsedFile]) -> dict[str, str]:
    names = set()
    for line in TRIGGERS_PL.read_text(encoding="utf-8").splitlines():
        if m := TRIGGER_FACT.match(line):
            names.add(m.group(1))
    out = {}
    for f in files:
        for c in f.classes:
            if c.kotlin_name in names and c.fqn.startswith(API_PKG + "triggers."):
                out[c.fqn] = c.kotlin_name
    missing = names - set(out.values())
    if missing:
        raise ValueError(f"kelas trigger tidak ditemukan: {sorted(missing)}")
    return out


def extract() -> dict[str, Owner]:
    files = load_files()
    roots = load_roots()
    roots.update(trigger_class_roots(files))
    return build_owners(files, roots)


def generate(owners: dict[str, Owner] | None = None) -> str:
    owners = owners if owners is not None else extract()
    out = [
        "% GENERATED oleh scripts/extract_methods.py (T11). Jangan diedit manual.",
        "% Sumber: source Kotlin di vendor/ctjs (tree-sitter-kotlin). Aturan pemetaan: docstring skrip",
        "% dan kb/README.md. Max `inf` = vararg. Akses properti bean (`x` dari getX) dicatat sebagai",
        "% method(C, x, 0, 0). Kelas bersarang memakai nama 'Luar.Dalam'.",
        "",
    ]
    for name in sorted(owners, key=str.lower):
        o = owners[name]
        p = o.decl.path
        out.append(f"% --- {name} ({o.decl.kind} {o.decl.fqn}) ---")
        for e in o.extends:
            fact = f"extends({atom(name)}, {atom(e.parent)})"
            out += [f"{fact}.", f"source({fact}, '{p}', {e.line})."]
        for m in o.methods:
            fact = f"method({atom(name)}, {atom(m.name)}, {m.min}, {_num(m.max)})"
            out += [f"{fact}.", f"source({fact}, '{p}', {m.line})."]
        for r in o.returns:
            fact = f"returns({atom(name)}, {atom(r.member)}, {atom(r.type)})"
            out += [f"{fact}.", f"source({fact}, '{p}', {r.line})."]
        if o.complete:
            fact = f"complete_owner({atom(name)})"
            out += [f"{fact}.", f"source({fact}, '{p}', {o.decl.line})."]
        out.append("")
    return "\n".join(out)


def generate_signatures(owners: dict[str, Owner] | None = None) -> str:
    """Data tanda tangan parameter & tipe untuk context prompt (tidak dipakai rules.pl)."""
    owners = owners if owners is not None else extract()
    data = {name: owners[name].signatures for name in sorted(owners, key=str.lower)}
    return json.dumps(data, ensure_ascii=False, indent=2) + "\n"


# ---------------------------------------------------------------- pembanding ctjs.api

API_CLASS = re.compile(r"^public (?:[\w ]*?)class ([\w/$]+)")
API_FUN = re.compile(r"^\tpublic (static )?(?:[\w ]*?)fun (\S+) \(")
API_FIELD = re.compile(r"^\tpublic (static )?(?:[\w ]*?)field (\S+) ")


def compare_api(owners: dict[str, Owner]) -> list[str]:
    """Bandingkan nama member dengan api/ctjs.api untuk file yang tidak berubah sejak dump."""
    dump_commit = subprocess.run(["git", "-C", str(CTJS_DIR), "log", "-1", "--format=%H", "--", "api/ctjs.api"],
                                 capture_output=True, text=True, check=True).stdout.strip()
    changed = set(subprocess.run(["git", "-C", str(CTJS_DIR), "diff", "--name-only", dump_commit, "HEAD"],
                                 capture_output=True, text=True, check=True).stdout.split())
    api: dict[str, dict[str, bool]] = {}
    cur = None
    for line in (CTJS_DIR / "api" / "ctjs.api").read_text(encoding="utf-8").splitlines():
        if m := API_CLASS.match(line):
            cur = api.setdefault(m.group(1).replace("/", ".").replace("$", "."), {})
        elif cur is not None and (m := API_FUN.match(line) or API_FIELD.match(line)):
            nm = m.group(2)
            if "$" in nm or nm == "<init>":
                continue
            cur[nm] = bool(m.group(1))
    report = []
    for o in owners.values():
        d = o.decl
        if d.path in changed or d.fqn not in api:
            continue
        # bandingkan member mentah (tanpa akses bean dan kelas bersarang, yang tidak ada di dump)
        ours = {m.name for m in d.members if m.kind != "nested"}
        dumped = {n for n, st in api[d.fqn].items() if (st or d.kind != "object")}
        extra_dump = sorted(dumped - ours)
        extra_ours = sorted(ours - dumped)
        if extra_dump or extra_ours:
            report.append(f"{o.name}: hanya di ctjs.api={extra_dump} hanya di kita={extra_ours}")
    return report


def main() -> int:
    ap = argparse.ArgumentParser()
    ap.add_argument("--check", action="store_true", help="exit 1 jika methods.pl tidak sesuai source")
    ap.add_argument("--compare-api", action="store_true", help="laporkan beda nama member vs api/ctjs.api")
    args = ap.parse_args()
    if not (CTJS_DIR / JS_PATH).exists():
        print("vendor/ctjs belum ada; jalankan scripts/fetch_ctjs.sh", file=sys.stderr)
        return 1
    owners = extract()
    issues = [f"{o.name}: {i}" for o in owners.values() for i in o.decl.issues]
    if args.compare_api:
        print("\n".join(compare_api(owners)) or "tidak ada beda")
        return 0
    text = generate(owners)
    sigs = generate_signatures(owners)
    if args.check:
        ok_pl = OUT_PATH.read_text(encoding="utf-8") == text
        ok_sig = OUT_SIGNATURES.exists() and OUT_SIGNATURES.read_text(encoding="utf-8") == sigs
        return 0 if ok_pl and ok_sig else 1
    OUT_PATH.write_text(text, encoding="utf-8", newline="\n")
    OUT_SIGNATURES.write_text(sigs, encoding="utf-8", newline="\n")
    n_m = sum(len(o.methods) for o in owners.values())
    n_e = sum(len(o.extends) for o in owners.values())
    n_r = sum(len(o.returns) for o in owners.values())
    n_c = sum(o.complete for o in owners.values())
    print(f"{OUT_PATH.relative_to(ROOT)}: {len(owners)} owner, {n_m} method, {n_e} extends, "
          f"{n_r} returns, {n_c} complete_owner")
    print(f"{OUT_SIGNATURES.relative_to(ROOT)}: {sum(len(v) for o in owners.values() for v in o.signatures.values())} signature")
    if issues:
        print("Masalah (owner terkait tidak complete):\n  " + "\n  ".join(issues))
    return 0


if __name__ == "__main__":
    sys.exit(main())
