"""Kode JavaScript -> daftar ApiUsage (rencana proyek bagian 7; T30-T32).

Cakupan bertahap (lihat docs/CONTRACTS.md, field `level`):
  Level 1: register("x", ...), createCustomTrigger("x"), identifier global tak terdeklarasi (class_ref),
           Java.type(...) / Packages.* / java.* / net.* / com.* / org.* (java_access)
  Level 2: Owner.method(...) dengan jumlah argumen, Owner.prop (arg_count None), modifier berantai
           register(...).m() (juga lewat variabel), alias `const R = Renderer`
  Level 3: tipe variabel dari argumen callback (callback_arg/4) dan tipe kembalian (returns/3), rantai
           A.b().c(); lewat `TypeOracle` (KnowledgeBase, atau tiruan di test)
Pola di luar itu: owner '?' -> rule engine memberi UNRESOLVED.

Penyederhanaan (dicatat di docs/PROGRESS.md):
  - Scope = fungsi (bukan blok). Variabel yang dideklarasikan lebih dari sekali di scope yang sama atau
    di-assign ulang dianggap bertipe tak diketahui ('?').
  - Receiver yang jelas bukan objek CTJS (literal, builtin JS, objek Java dari java_access, fungsi/kelas
    buatan pengguna) tidak menghasilkan usage. Receiver yang tidak diketahui -> owner '?'.
  - Member universal JVM/JS (toString, equals, ...; js_builtins.UNIVERSAL_MEMBERS) tidak dicatat.
  - class_ref dicatat sekali per (nama, baris). `register`/`createCustomTrigger` tidak dicatat sebagai
    class_ref karena sudah diwakili usage trigger.
"""

from __future__ import annotations

from dataclasses import dataclass, field
from typing import Protocol

import tree_sitter as ts
import tree_sitter_javascript as tsjs

from .js_builtins import JAVA_ROOTS, JS_BUILTINS, UNIVERSAL_MEMBERS
from .verdict import ApiUsage

_PARSER = ts.Parser(ts.Language(tsjs.language()))

UNKNOWN = "?"


class _JS:  # penanda: nilai JS/Java biasa, bukan objek CTJS -> tidak ada usage
    def __repr__(self) -> str:
        return "JS"


JSV = _JS()

FUNCTION_NODES = {"function_declaration", "function_expression", "arrow_function", "method_definition",
                  "generator_function_declaration", "generator_function", "function"}
LITERAL_NODES = {"string", "template_string", "number", "true", "false", "null", "undefined", "array", "object",
                 "regex", "arrow_function", "function_expression", "function", "class", "binary_expression",
                 "unary_expression"}
NO_CLASS_REF = {"register", "createCustomTrigger", "Java"}


class TypeOracle(Protocol):
    def callback_types(self, trigger: str) -> dict:  # {indeks int | 'last': tipe}
        ...

    def return_type(self, owner: str, member: str) -> str | None:
        ...


class _NoOracle:
    def callback_types(self, trigger: str) -> dict:
        return {}

    def return_type(self, owner: str, member: str) -> str | None:
        return None


@dataclass
class Extraction:
    usages: list[ApiUsage] = field(default_factory=list)
    custom_triggers: list[str] = field(default_factory=list)
    syntax_error: bool = False


@dataclass
class _Binding:
    kind: str  # var | param | js
    init: object = None  # node inisialisasi (var)
    param_type: object = None  # tipe parameter callback (param)
    count: int = 0
    reassigned: bool = False


def _line(n) -> int:
    return n.start_point[0] + 1


class _Extractor:
    def __init__(self, code: str, oracle: TypeOracle | None) -> None:
        self.src = code.encode("utf-8")
        self.tree = _PARSER.parse(self.src)
        self.oracle = oracle or _NoOracle()
        self.bindings: dict[tuple[int, str], _Binding] = {}
        self.decl_ids: set[int] = set()  # node identifier di posisi deklarasi
        self.out = Extraction(syntax_error=self.tree.root_node.has_error)
        self._seen_refs: set[tuple[str, int]] = set()
        self._typing: set[int] = set()  # pengaman rekursi tipe

    # ------------------------------------------------------------ utilitas
    def text(self, n) -> str:
        return self.src[n.start_byte:n.end_byte].decode("utf-8")

    def scope_of(self, n):
        p = n.parent
        while p is not None and p.type not in FUNCTION_NODES and p.type != "program":
            p = p.parent
        return p

    def scope_chain(self, n):
        s = self.scope_of(n)
        while s is not None:
            yield s
            s = self.scope_of(s) if s.type != "program" else None

    def lookup(self, name: str, at) -> _Binding | None:
        for s in self.scope_chain(at):
            b = self.bindings.get((s.id, name))
            if b is not None:
                return b
        return None

    def string_value(self, n) -> str | None:
        if n is not None and n.type == "string":
            return "".join(self.text(c) for c in n.named_children if c.type == "string_fragment")
        if n is not None and n.type == "template_string" and not any(
                c.type == "template_substitution" for c in n.named_children):
            return "".join(self.text(c) for c in n.named_children if c.type == "string_fragment")
        return None

    def call_args(self, call) -> list:
        args = call.child_by_field_name("arguments")
        return [a for a in (args.named_children if args else []) if a.type != "comment"]

    # ------------------------------------------------------------ pass 1: deklarasi
    def bind(self, scope, ident, binding: _Binding) -> None:
        name = self.text(ident)
        self.decl_ids.add(ident.id)
        key = (scope.id, name)
        if key in self.bindings:
            self.bindings[key].count += 1
            self.bindings[key].reassigned = True
        else:
            binding.count = 1
            self.bindings[key] = binding

    def bind_pattern(self, scope, pat, make) -> None:
        if pat is None:
            return
        if pat.type in ("identifier", "shorthand_property_identifier_pattern"):
            self.bind(scope, pat, make())
        elif pat.type == "pair_pattern":
            self.bind_pattern(scope, pat.child_by_field_name("value"), make)
        elif pat.type == "assignment_pattern":
            self.bind_pattern(scope, pat.child_by_field_name("left"), make)
        else:  # object_pattern, array_pattern, rest_pattern, ...
            for c in pat.named_children:
                if c.type != "property_identifier":
                    self.bind_pattern(scope, c, make)

    def register_trigger_of(self, fn) -> str | None:
        """Nama trigger jika fungsi `fn` adalah argumen callback register("x", fn)."""
        args = fn.parent
        if args is None or args.type != "arguments":
            return None
        call = args.parent
        f = call.child_by_field_name("function")
        if f is None or self.text(f) != "register" or self.lookup("register", call):
            return None
        named = [a for a in args.named_children if a.type != "comment"]
        if len(named) < 2 or named[1].id != fn.id:
            return None
        name = self.string_value(named[0])
        return name.lower() if name else None

    def declare(self, n) -> None:
        t = n.type
        if t == "variable_declarator":
            name = n.child_by_field_name("name")
            value = n.child_by_field_name("value")
            scope = self.scope_of(n)
            if name.type == "identifier":
                self.bind(scope, name, _Binding("var", init=value))
            else:
                self.bind_pattern(scope, name, lambda: _Binding("var"))
        if t in ("function_declaration", "generator_function_declaration", "class_declaration"):
            name = n.child_by_field_name("name")
            if name is not None:
                self.bind(self.scope_of(n), name, _Binding("js"))
        if t in FUNCTION_NODES:
            params = n.child_by_field_name("parameters")
            single = n.child_by_field_name("parameter")
            plist = [single] if single is not None else [c for c in (params.named_children if params else [])
                                                         if c.type != "comment"]
            trig = self.register_trigger_of(n)
            types = self.oracle.callback_types(trig) if trig else {}
            for i, p in enumerate(plist):
                ptype = types.get(i)
                if ptype is None and i == len(plist) - 1 and p.type == "identifier":
                    ptype = types.get("last")
                if p.type == "identifier":
                    self.bind(n, p, _Binding("param", param_type=ptype or UNKNOWN))
                else:
                    self.bind_pattern(n, p, lambda: _Binding("param", param_type=UNKNOWN))
        if t == "catch_clause":
            p = n.child_by_field_name("parameter")
            if p is not None:
                self.bind_pattern(self.scope_of(n), p, lambda: _Binding("js"))
        if t == "for_in_statement":
            left = n.child_by_field_name("left")
            if left is not None and left.type in ("identifier", "object_pattern", "array_pattern") and any(
                    c.type in ("const", "let", "var") for c in n.children):
                self.bind_pattern(self.scope_of(n), left, lambda: _Binding("var"))
        for c in n.children:
            self.declare(c)

    def mark_reassignments(self, n) -> None:
        if n.type in ("assignment_expression", "augmented_assignment_expression"):
            left = n.child_by_field_name("left")
            if left is not None and left.type == "identifier":
                b = self.lookup(self.text(left), n)
                if b is not None:
                    b.reassigned = True
        elif n.type == "update_expression":
            arg = n.child_by_field_name("argument")
            if arg is not None and arg.type == "identifier":
                b = self.lookup(self.text(arg), n)
                if b is not None:
                    b.reassigned = True
        for c in n.children:
            self.mark_reassignments(c)

    # ------------------------------------------------------------ tipe
    def binding_type(self, b: _Binding):
        if b.kind == "js":
            return JSV
        if b.reassigned or b.count > 1:
            return UNKNOWN
        if b.kind == "param":
            return b.param_type
        if b.init is None:
            return UNKNOWN
        return self.type_of(b.init)

    def type_of(self, n):
        if n is None:
            return UNKNOWN
        if n.id in self._typing:
            return UNKNOWN
        self._typing.add(n.id)
        try:
            return self._type_of(n)
        finally:
            self._typing.discard(n.id)

    def _type_of(self, n):
        t = n.type
        if t == "parenthesized_expression":
            inner = [c for c in n.named_children if c.type != "comment"]
            return self.type_of(inner[0]) if inner else UNKNOWN
        if t in LITERAL_NODES:
            return JSV
        if t == "identifier":
            name = self.text(n)
            b = self.lookup(name, n)
            if b is not None:
                return self.binding_type(b)
            if name in JS_BUILTINS or name in JAVA_ROOTS or name == "Java":
                return JSV
            return name  # global tak terdeklarasi: nama kelas/objek CTJS (atau karangan)
        if t == "new_expression":
            c = n.child_by_field_name("constructor")
            if c is not None and c.type == "identifier":
                ty = self.type_of(c)
                return ty if isinstance(ty, str) and ty != UNKNOWN else (JSV if ty is JSV else UNKNOWN)
            return UNKNOWN
        if t == "call_expression":
            f = n.child_by_field_name("function")
            if f.type == "identifier" and self.text(f) == "register" and not self.lookup("register", n):
                args = self.call_args(n)
                name = self.string_value(args[0]) if args else None
                return ("trigger", name.lower() if name else UNKNOWN)
            if f.type == "member_expression":
                if self.is_java(f):
                    return JSV
                obj_t = self.type_of(f.child_by_field_name("object"))
                prop = self.text(f.child_by_field_name("property"))
                return self.member_type(obj_t, prop)
            return UNKNOWN
        if t == "member_expression":
            if self.is_java(n):
                return JSV
            obj_t = self.type_of(n.child_by_field_name("object"))
            prop = self.text(n.child_by_field_name("property"))
            return self.member_type(obj_t, prop)
        return UNKNOWN

    def member_type(self, obj_t, prop: str):
        if obj_t is JSV:
            return JSV
        if isinstance(obj_t, tuple):  # modifier trigger mengembalikan trigger untuk chaining
            return obj_t
        if obj_t == UNKNOWN:
            return UNKNOWN
        return self.oracle.return_type(obj_t, prop) or UNKNOWN

    # ------------------------------------------------------------ java
    def java_root(self, n):
        """Identifier akar rantai member n, atau None."""
        while n.type in ("member_expression", "call_expression"):
            n = n.child_by_field_name("object") if n.type == "member_expression" else n.child_by_field_name(
                "function")
        return n if n.type == "identifier" else None

    def is_java(self, member) -> bool:
        root = self.java_root(member)
        if root is None:
            return False
        name = self.text(root)
        return (name in JAVA_ROOTS or name == "Java") and self.lookup(name, root) is None

    # ------------------------------------------------------------ pass 2: usage
    def emit(self, u: ApiUsage) -> None:
        self.out.usages.append(u)

    def visit(self, n) -> None:
        t = n.type
        if t == "call_expression":
            self.visit_call(n)
        elif t == "member_expression":
            self.visit_member(n)
        elif t in ("identifier", "shorthand_property_identifier"):
            self.visit_identifier(n)
        for c in n.children:
            self.visit(c)

    def visit_call(self, n) -> None:
        f = n.child_by_field_name("function")
        if f.type == "identifier" and not self.lookup(self.text(f), n):
            name = self.text(f)
            args = self.call_args(n)
            first = self.string_value(args[0]) if args else None
            if name == "register" and first is not None:
                self.emit(ApiUsage(kind="trigger", member=first.lower(), line=_line(f)))
            elif name == "createCustomTrigger" and first is not None:
                self.out.custom_triggers.append(first.lower())
        elif f.type == "member_expression":
            obj = f.child_by_field_name("object")
            if obj.type == "identifier" and self.text(obj) == "Java" and not self.lookup("Java", obj):
                args = self.call_args(n)
                target = self.string_value(args[0]) if args else None
                self.emit(ApiUsage(kind="java_access", member=target or self.text(f), line=_line(f)))

    def visit_member(self, n) -> None:
        obj = n.child_by_field_name("object")
        prop_node = n.child_by_field_name("property")
        if prop_node is None or prop_node.type != "property_identifier":
            return
        if self.is_java(n):
            parent = n.parent
            outer = parent is None or not (parent.type == "member_expression"
                                           and parent.child_by_field_name("object").id == n.id)
            root = self.java_root(n)
            if outer and self.text(root) != "Java":
                self.emit(ApiUsage(kind="java_access", member="".join(self.text(n).split()), line=_line(n)))
            return
        prop = self.text(prop_node)
        if prop in UNIVERSAL_MEMBERS:
            return
        parent = n.parent
        is_call = parent is not None and parent.type == "call_expression" and \
            parent.child_by_field_name("function").id == n.id
        owner = self.type_of(obj)
        line = _line(prop_node)
        if owner is JSV:
            return
        if isinstance(owner, tuple):
            self.emit(ApiUsage(kind="chain", owner=owner[1], member=prop, line=line))
            return
        argc = len(self.call_args(parent)) if is_call else None
        self.emit(ApiUsage(kind="call", owner=owner, member=prop, arg_count=argc, line=line))

    def visit_identifier(self, n) -> None:
        if n.id in self.decl_ids:
            return
        name = self.text(n)
        if name in JS_BUILTINS or name in JAVA_ROOTS or name in NO_CLASS_REF:
            return
        parent = n.parent
        if parent is not None and parent.type in ("labeled_statement", "break_statement", "continue_statement"):
            return
        if self.lookup(name, n) is not None:
            return
        key = (name, _line(n))
        if key in self._seen_refs:
            return
        self._seen_refs.add(key)
        self.emit(ApiUsage(kind="class_ref", member=name, line=_line(n)))

    def run(self) -> Extraction:
        root = self.tree.root_node
        self.declare(root)
        self.mark_reassignments(root)
        self.visit(root)
        self.out.usages.sort(key=lambda u: u.line or 0)  # stabil: urutan kemunculan dalam satu baris tetap
        return self.out


def extract(code: str, oracle: TypeOracle | None = None) -> Extraction:
    """Ekstrak semua ApiUsage dan nama custom trigger dari kode. `oracle` untuk level 3 (tipe)."""
    return _Extractor(code, oracle).run()


def extract_usages(code: str, oracle: TypeOracle | None = None) -> list[ApiUsage]:
    return extract(code, oracle).usages
