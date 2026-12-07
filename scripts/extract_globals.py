#!/usr/bin/env python3
"""T10: ekstrak daftar global dan kelas terekspos dari moduleProvidedLibs.js ke kb/facts/globals.pl.

Aturan:
  loadClass("com.chattriggers....X")        -> class('X')
  loadClass("com.chattriggers....X", "A")   -> class('A')
  loadClass("<paket lain>.X"[, "A"])        -> global('X' atau 'A')  (terekspos, member tidak dicek)
  global.nama = ...                         -> global(nama)
  Object.defineProperty(globalObject, "n")  -> global(n)            (console)
Setiap fakta diberi source/3 berisi path relatif repo CTJS dan nomor baris deklarasinya.

Pemakaian: python scripts/extract_globals.py [--check]
"""

from __future__ import annotations

import argparse
import re
import sys
from dataclasses import dataclass
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(ROOT / "src"))
from kbs.config import CTJS_DIR  # noqa: E402

JS_PATH = "src/main/resources/assets/ctjs/js/moduleProvidedLibs.js"
OUT_PATH = ROOT / "kb" / "facts" / "globals.pl"
CTJS_PACKAGE = "com.chattriggers."

LOAD_CLASS = re.compile(r'^\s*loadClass\(\s*"([\w.]+)"\s*(?:,\s*"(\w+)"\s*)?\)\s*;')
GLOBAL_ASSIGN = re.compile(r"^\s*global\.(\w+)\s*=(?!=)")
DEFINE_GLOBAL = re.compile(r'^\s*Object\.defineProperty\(\s*globalObject\s*,\s*"(\w+)"')


@dataclass(frozen=True)
class Entry:
    kind: str  # "class" | "global"
    name: str
    line: int
    fqcn: str = ""  # hanya untuk hasil loadClass


def parse(text: str) -> list[Entry]:
    entries: list[Entry] = []
    for no, line in enumerate(text.splitlines(), start=1):
        if line.lstrip().startswith("//"):
            continue
        if m := LOAD_CLASS.match(line):
            fqcn, alias = m.group(1), m.group(2)
            name = alias or fqcn.rsplit(".", 1)[-1]
            kind = "class" if fqcn.startswith(CTJS_PACKAGE) else "global"
            entries.append(Entry(kind, name, no, fqcn))
        elif m := (GLOBAL_ASSIGN.match(line) or DEFINE_GLOBAL.match(line)):
            entries.append(Entry("global", m.group(1), no))
    return entries


def atom(name: str) -> str:
    return name if re.fullmatch(r"[a-z]\w*", name) else f"'{name}'"


def render(entries: list[Entry]) -> str:
    out = [
        "% GENERATED oleh scripts/extract_globals.py (T10). Jangan diedit manual.",
        f"% Sumber: {JS_PATH} @ vendor/ctjs.",
        "% class/1  : kelas CTJS (com.chattriggers.*) yang diekspos ke JS; member dicek lewat methods.pl.",
        "% global/1 : global lain (fungsi/objek prologue, kelas non-CTJS seperti GL11); member tidak dicek.",
        "",
    ]
    for kind in ("class", "global"):
        out.append(f"% --- {kind}/1 ---")
        for e in (x for x in entries if x.kind == kind):
            fact = f"{kind}({atom(e.name)})"
            out.append(f"{fact}.")
            out.append(f"source({fact}, '{JS_PATH}', {e.line}).")
        out.append("")
    return "\n".join(out)


def main() -> int:
    ap = argparse.ArgumentParser()
    ap.add_argument("--check", action="store_true", help="gagal jika globals.pl tidak sesuai hasil ekstraksi")
    args = ap.parse_args()

    src = CTJS_DIR / JS_PATH
    if not src.exists():
        print(f"{src} tidak ada; jalankan scripts/fetch_ctjs.sh", file=sys.stderr)
        return 1
    entries = parse(src.read_text(encoding="utf-8"))

    names = [(e.kind, e.name) for e in entries]
    dupes = {n for n in names if names.count(n) > 1}
    if dupes:
        print(f"duplikat: {sorted(dupes)}", file=sys.stderr)
        return 1
    both = {e.name for e in entries if e.kind == "class"} & {e.name for e in entries if e.kind == "global"}
    if both:
        print(f"nama sekaligus class dan global: {sorted(both)}", file=sys.stderr)
        return 1

    text = render(entries)
    if args.check:
        return 0 if OUT_PATH.read_text(encoding="utf-8") == text else 1
    OUT_PATH.write_text(text, encoding="utf-8", newline="\n")
    n_class = sum(e.kind == "class" for e in entries)
    print(f"{OUT_PATH.relative_to(ROOT)}: {n_class} class, {len(entries) - n_class} global")
    return 0


if __name__ == "__main__":
    sys.exit(main())
