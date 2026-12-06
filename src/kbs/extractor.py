"""Kode JavaScript -> daftar ApiUsage.

Cakupan bertahap (lihat docs/CONTRACTS.md, field `level`):
  Level 1: register("x", ...), referensi nama kelas (Tessellator, ChatLib, ...)
  Level 2: Owner.method(...) dengan jumlah argumen, modifier berantai, alias `const p = Player`
  Level 3: tipe variabel dari argumen callback / tipe kembalian (lookup ke KB), rantai metode
Pola di luar itu dikembalikan apa adanya; rule engine memberinya UNRESOLVED.
"""

from __future__ import annotations

from .verdict import ApiUsage


def extract_usages(code: str) -> list[ApiUsage]:
    raise NotImplementedError("TODO: parser JS (tree-sitter-javascript)")
