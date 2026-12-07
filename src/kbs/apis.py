"""Notasi API kasus uji (docs/CONTRACTS.md bagian 3) dan pencocokannya dengan ApiUsage.

Notasi:
  register:<trigger>   trigger (huruf besar/kecil diabaikan)
  Owner.member         metode/properti; cocok dengan `call` pada Owner atau subkelasnya, atau `chain`
                       pada trigger yang kelasnya Owner/subkelasnya (mis. ChatTrigger.setCriteria)
  Name                 kelas atau global (class_ref), mis. TextComponent, cancel
  A|B                  alternatif: cukup salah satu
Dipakai T41-T43 (pemeriksaan kasus) dan T60 (task accuracy).
"""

from __future__ import annotations

from dataclasses import dataclass

from .verdict import ApiUsage


@dataclass(frozen=True)
class ApiSymbol:
    kind: str  # trigger | method | name
    owner: str | None
    member: str

    def __str__(self) -> str:
        if self.kind == "trigger":
            return f"register:{self.member}"
        return f"{self.owner}.{self.member}" if self.kind == "method" else self.member


def parse_symbol(s: str) -> ApiSymbol:
    s = s.strip()
    if s.startswith("register:"):
        return ApiSymbol("trigger", None, s.removeprefix("register:").lower())
    if "." in s:
        owner, member = s.rsplit(".", 1)
        return ApiSymbol("method", owner, member)
    return ApiSymbol("name", None, s)


def parse_api(api: str) -> list[ApiSymbol]:
    return [parse_symbol(a) for a in api.split("|")]


class _Hier:
    """Cache superkelas/kelas trigger dari KB (opsional: tanpa KB, owner harus sama persis)."""

    def __init__(self, kb) -> None:
        self.kb = kb
        self._anc: dict[str, set[str]] = {}
        self._tcls: dict[str, str | None] = {}

    def is_a(self, owner: str | None, target: str) -> bool:
        if owner is None:
            return False
        if owner == target:
            return True
        if self.kb is None:
            return False
        if owner not in self._anc:
            self._anc[owner] = set(self.kb.ancestors(owner))
        return target in self._anc[owner]

    def trigger_class(self, trigger: str) -> str | None:
        if self.kb is None:
            return None
        if trigger not in self._tcls:
            self._tcls[trigger] = self.kb.trigger_class_of(trigger)
        return self._tcls[trigger]


def symbol_used(sym: ApiSymbol, usages: list[ApiUsage], kb=None, _h: _Hier | None = None) -> bool:
    h = _h or _Hier(kb)
    for u in usages:
        if sym.kind == "trigger" and u.kind == "trigger" and (u.member or "").lower() == sym.member:
            return True
        if sym.kind == "name" and u.kind == "class_ref" and u.member == sym.member:
            return True
        if sym.kind == "method" and u.member == sym.member:
            if u.kind == "call" and h.is_a(u.owner, sym.owner):
                return True
            if u.kind == "chain" and u.owner not in (None, "?"):
                k = h.trigger_class(u.owner)
                if k is not None and h.is_a(k, sym.owner):
                    return True
    return False


def api_used(api: str, usages: list[ApiUsage], kb=None) -> bool:
    h = _Hier(kb)
    return any(symbol_used(s, usages, kb, h) for s in parse_api(api))


def task_correct(case: dict, usages: list[ApiUsage], kb=None) -> bool:
    """Semua required_apis terpenuhi dan tidak ada forbidden_apis (rencana proyek bagian 9, task accuracy)."""
    return all(api_used(a, usages, kb) for a in case.get("required_apis", [])) and \
        not any(api_used(a, usages, kb) for a in case.get("forbidden_apis", []))
