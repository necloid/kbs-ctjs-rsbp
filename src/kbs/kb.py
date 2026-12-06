"""Jembatan Python <-> SWI-Prolog. Satu-satunya modul yang boleh memanggil Prolog."""

from __future__ import annotations

from .verdict import ApiUsage, Verdict


class KnowledgeBase:
    def __init__(self, rules_path=None) -> None:
        # TODO: muat kb/rules.pl lewat pyswip (Prolog().consult(...))
        self.rules_path = rules_path

    def check(self, usage: ApiUsage) -> Verdict:
        """Panggil verdict/6 untuk satu pemakaian API, lalu ambil source/3 untuk setiap bukti."""
        raise NotImplementedError

    def check_all(self, usages: list[ApiUsage]) -> list[Verdict]:
        return [self.check(u) for u in usages]

    def context_for(self, names: list[str]) -> str:
        """Fakta KB yang relevan dalam bentuk teks, untuk konfigurasi llm_context dan llm_kbs."""
        raise NotImplementedError
