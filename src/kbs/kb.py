"""Jembatan Python <-> SWI-Prolog. Satu-satunya modul yang boleh memanggil Prolog.

Memakai pyswip (sudah dicek jalan di Windows dengan SWI-Prolog 11 + Python 3.14). pyswip memakai satu
mesin Prolog per proses, jadi aturan dan fakta dimuat sekali (lihat `_engine`).

Pemetaan ApiUsage -> term Prolog (kb/rules.pl):
  call       -> call(Owner, Member, ArgCount)   Owner None -> '?'; ArgCount None -> none (akses properti)
  trigger    -> trigger(Member)
  class_ref  -> class_ref(Member)
  chain      -> chain(Owner, Member)            Owner = nama trigger, Member = modifier
  java_access-> java_access(Member)
"""

from __future__ import annotations

import json
from pathlib import Path

from .config import KB_RULES
from .verdict import ApiUsage, Evidence, Status, Verdict

_ENGINES: dict[str, object] = {}

# Sumber untuk bukti yang di-assert per kode (bukan fakta statis KB).
CODE_SOURCE = "<code>"


def _engine(rules_path: Path):
    """Muat rules.pl (dan kb/facts lewat initialization) sekali per proses."""
    key = str(Path(rules_path).resolve())
    if key not in _ENGINES:
        from pyswip import Prolog

        prolog = Prolog()
        prolog.consult(key.replace("\\", "/"))
        _ENGINES[key] = prolog
    return _ENGINES[key]


def atom(value: str) -> str:
    """Atom Prolog yang selalu dikutip, dengan escape untuk ' dan \\."""
    return "'" + value.replace("\\", "\\\\").replace("'", "\\'") + "'"


def usage_term(u: ApiUsage) -> str:
    if u.kind == "call":
        owner = atom(u.owner) if u.owner else "'?'"
        argc = str(u.arg_count) if u.arg_count is not None else "none"
        return f"call({owner}, {atom(u.member or '')}, {argc})"
    if u.kind in ("trigger", "class_ref", "java_access"):
        return f"{u.kind}({atom(u.member or '')})"
    if u.kind == "chain":
        return f"chain({atom(u.owner or '?')}, {atom(u.member or '')})"
    raise ValueError(f"jenis usage tidak dikenal: {u.kind}")


def _s(x) -> str:
    return x.decode() if isinstance(x, bytes) else str(x)


class KnowledgeBase:
    def __init__(self, rules_path: Path | str | None = None, signatures_path: Path | str | None = None) -> None:
        self.rules_path = Path(rules_path or KB_RULES)
        self.prolog = _engine(self.rules_path)
        sig_path = Path(signatures_path) if signatures_path is not None else self.rules_path.parent / "signatures.json"
        self._signatures: dict[str, dict[str, list[dict]]] = (
            json.loads(sig_path.read_text(encoding="utf-8")) if sig_path.is_file() else {}
        )

    def _one(self, query: str) -> dict | None:
        res = list(self.prolog.query(query, maxresult=1))
        return res[0] if res else None

    # ------------------------------------------------------------ putusan

    def check(self, usage: ApiUsage) -> Verdict:
        """Panggil verdict/6 untuk satu pemakaian API, lalu ambil source/3 untuk setiap bukti."""
        q = (
            f"verdict({usage_term(usage)}, S, R, Rp, Rule, Ev), "
            "format(atom(RS), '~q', [R]), format(atom(RpS), '~w', [Rp]), format(atom(RuleS), '~w', [Rule]), "
            "findall([FS, File, Line], (member(F, Ev), format(atom(FS), '~q', [F]), "
            f"(source(F, File, Line) -> true ; File = {atom(CODE_SOURCE)}, Line = 0)), EvL)"
        )
        r = self._one(q)
        if r is None:  # tidak mungkin: rules.pl punya fallback R0
            raise RuntimeError(f"verdict/6 gagal untuk {usage}")
        evidence = []
        for fact, file, line in r["EvL"]:
            file, line = _s(file), int(line)
            if file == CODE_SOURCE and usage.line is not None:
                line = usage.line
            evidence.append(Evidence(fact=_s(fact), file=file, line=line))
        repl = _s(r["RpS"])
        return Verdict(
            usage=usage,
            status=Status(_s(r["S"]).upper()),
            reason=_s(r["RS"]),
            rule=_s(r["RuleS"]),
            replacement=None if repl == "none" else repl,
            evidence=tuple(evidence),
        )

    def check_all(self, usages: list[ApiUsage]) -> list[Verdict]:
        return [self.check(u) for u in usages]

    def hallucination_type(self, usage: ApiUsage) -> str | None:
        """`outdated` | `invented` untuk putusan unsupported, selain itu None."""
        r = self._one(f"hallucination_type({usage_term(usage)}, T)")
        return _s(r["T"]) if r else None

    # ------------------------------------------------------------ oracle tipe (extractor level 3)

    def callback_types(self, trigger: str) -> dict:
        """{indeks (int) atau 'last': tipe} dari callback_arg/4 untuk trigger (huruf kecil)."""
        rows = self._all(f"callback_arg({atom(trigger.lower())}, I, _, T)", "[I, T]")
        out: dict = {}
        for i, t in rows:
            i = _s(i)
            out[int(i) if i.lstrip("-").isdigit() else i] = _s(t)
        return out

    def return_type(self, owner: str, member: str) -> str | None:
        """Tipe kembalian member (returns/3), dicari di owner lalu superkelasnya (terdekat dulu)."""
        r = self._one(
            f"findall(L-T, (ancestor({atom(owner)}, A, P), returns(A, {atom(member)}, T), length(P, L)), Xs), "
            "keysort(Xs, [_-T0|_]), format(atom(R), '~w', [T0])")
        return _s(r["R"]) if r else None

    def class_names(self) -> list[str]:
        return sorted(_s(c) for c in self._all("class(C)", "C"))

    def trigger_names(self) -> list[str]:
        return sorted(_s(t) for t in self._all("trigger(T, _)", "T"))

    def ancestors(self, owner: str) -> list[str]:
        """Owner sendiri dan semua superkelasnya di KB."""
        return self._ancestors(owner)

    def trigger_class_of(self, trigger: str) -> str | None:
        r = self._one(f"trigger_class({atom(trigger.lower())}, K, _), format(atom(KS), '~w', [K])")
        return _s(r["KS"]) if r else None

    def api_sources(self, kind: str, owner: str | None, member: str) -> list[tuple[str, int]]:
        """Sumber (file, baris) dari fakta KB untuk satu simbol notasi kasus uji, terurut.

        kind: trigger | method | name. Simbol yang dihapus memakai fakta removed_*; selain itu fakta
        trigger/method/class/global. Kosong jika simbol tidak dikenal KB."""
        if kind == "trigger":
            t = atom(member.lower())
            goals = [f"F = removed_trigger({t}, _)", f"F = trigger({t}, _)"]
        elif kind == "method":
            o, m = atom(owner), atom(member)
            goals = [f"F = removed_method({o}, {m}, _)", f"F = method({o}, {m}, _, _)"]
        else:
            n = atom(member)
            goals = [f"F = removed_class({n}, _)", f"F = class({n})", f"F = global({n})"]
        for g in goals:  # removed_* lebih dulu: untuk simbol usang itulah buktinya
            rows = self._all(f"{g}, source(F, File, Line)", "[File, Line]")
            if rows:
                return sorted({(_s(f), int(ln)) for f, ln in rows}, key=lambda x: (x[0], x[1]))
        return []

    # ------------------------------------------------------------ custom trigger

    def assert_custom_triggers(self, names: list[str]) -> None:
        """Trigger dari createCustomTrigger("x") di kode; nama di-lowercase seperti Register.kt:42."""
        for n in names:
            self._one(f"assertz(custom_trigger({atom(n.lower())}))")

    def retract_custom_triggers(self) -> None:
        self._one("retractall(custom_trigger(_))")

    # ------------------------------------------------------------ konteks prompt (rencana proyek bagian 10.2)

    def _all(self, query: str, var: str) -> list:
        r = self._one(f"findall({var}, ({query}), L)")
        return list(r["L"]) if r else []

    def _methods(self, owner: str) -> list[tuple[str, int, str]]:
        rows = self._all(
            f"method({atom(owner)}, M, Lo, Hi), format(atom(HS), '~w', [Hi])", "[M, Lo, HS]")
        return sorted((_s(m), int(lo), _s(hi)) for m, lo, hi in rows)

    def _ancestors(self, owner: str) -> list[str]:
        rows = self._all(f"ancestor({atom(owner)}, A, _)", "A")
        return [_s(a) for a in rows]

    @staticmethod
    def _arity(lo: int, hi: str) -> str:
        if hi == "inf":
            return f"[{lo}+ args]"
        if str(lo) == hi:
            return f"[{lo} arg]" if lo == 1 else f"[{lo} args]"
        return f"[{lo}-{hi} args]"

    @staticmethod
    def _without_bean_props(methods: list[tuple[str, int, str]]) -> list[tuple[str, int, str]]:
        names = {m for m, _, _ in methods}

        def is_bean(m: str) -> bool:
            cap = m[:1].upper() + m[1:]
            return m[:1].islower() and (f"get{cap}" in names or f"is{cap}" in names)

        return [x for x in methods if not is_bean(x[0])]

    @staticmethod
    def _format_param(p: dict) -> str:
        t = f": {p['type']}" if p.get("type") else ""
        if p.get("vararg"):
            return f"vararg {p['name']}{t}"
        if p.get("optional"):
            return f"{p['name']}?{t}"
        return f"{p['name']}{t}"

    @classmethod
    def _format_signature(cls, member: str, sig: dict) -> str:
        if sig.get("kind") in ("field", "nested"):
            ret = sig.get("return_type")
            return f"{member}: {ret}" if ret else member
        params = ", ".join(cls._format_param(p) for p in sig.get("params", ()))
        ret = f": {sig['return_type']}" if sig.get("return_type") else ""
        return f"{member}({params}){ret}"

    def _member_lines(self, owner: str, member: str, lo: int, hi: str) -> list[str]:
        sigs = self._signatures.get(owner, {}).get(member)
        if sigs:
            return [self._format_signature(member, s) for s in sigs]
        return [f"{member} {self._arity(lo, hi)}"]

    def _modifier_lines(self, trigger_cls: str, member: str) -> list[str]:
        for anc in self._ancestors(trigger_cls):
            sigs = self._signatures.get(anc, {}).get(member)
            if sigs:
                return [self._format_signature(member, s) for s in sigs]
        return [member]

    def context_for(self, names: list[str]) -> str:
        """Fakta KB yang relevan dalam bentuk teks, untuk konfigurasi llm_context dan llm_kbs.

        `names`: nama kelas/owner (mis. 'ChatLib', 'Settings.SkinWrapper') dan/atau nama trigger.
        Keluaran deterministik (diurutkan), tidak bergantung urutan input.
        """
        out = ["Verified ChatTriggers 3.x API facts:",
               # moduleProvidedLibs.js:148 (global register) dan Register.kt:28 (mengembalikan Trigger)
               '- Triggers are registered with the global function register("<trigger name>", callback). '
               'It returns the trigger, so modifiers chain on it: '
               'register("<trigger name>", callback).<modifier>(...)']
        removed: list[str] = []
        for name in sorted(set(names), key=str.lower):
            a = atom(name)
            is_owner = self._one(f"is_owner({a})") is not None
            if is_owner:
                parents = [p for p in self._ancestors(name) if p != name]
                head = f"- class {name}" + (f" (extends {', '.join(parents)})" if parents else "")
                out.append(head)
                for m, lo, hi in self._without_bean_props(self._methods(name)):
                    for sig_line in self._member_lines(name, m, lo, hi):
                        out.append(f"  {sig_line}")
                for m, r in sorted((_s(m), _s(r)) for m, r in self._all(
                        f"removed_method({a}, M, R0), format(atom(R), '~w', [R0])", "[M, R]")):
                    removed.append(f"- REMOVED {name}.{m}() -> " + ("no replacement" if r == "none" else f"use {r}"))
            tl = name.lower()
            trig = self._one(f"trigger({atom(tl)}, K)")
            if trig:
                k = _s(trig["K"])
                args = sorted((_s(i), _s(t)) for i, t in self._all(
                    f"callback_arg({atom(tl)}, I0, _, T), format(atom(I), '~w', [I0])", "[I, T]"))
                mods = sorted({m for anc in self._ancestors(k) for m, _, _ in self._without_bean_props(self._methods(anc))
                               if m[:1].islower() and m not in ("compareTo", "register")})  # tanpa kelas bersarang/konstanta
                cb = ", ".join(f"[{i}] {t}" for i, t in args) or "see docs"
                out.append(f'- trigger "{tl}" ({k}): callback args {cb}')
                if mods:
                    out.append("  modifiers:")
                    for m in mods:
                        for mod_line in self._modifier_lines(k, m):
                            out.append(f"  .{mod_line}")
            for r in self._all(f"removed_class({a}, R0), format(atom(R), '~w', [R0])", "R"):
                r = _s(r)
                removed.append(f"- REMOVED class {name} -> " + ("no replacement" if r == "none" else f"use {r}"))
            for r in self._all(f"removed_trigger({atom(tl)}, R0), format(atom(R), '~w', [R0])", "R"):
                r = _s(r)
                removed.append(f'- REMOVED trigger "{tl}" -> ' + ("no replacement" if r == "none" else f'use "{r}"'))
        return "\n".join(out + removed) + "\n"

