#!/usr/bin/env python3
"""T14: validator KB. Memeriksa semua kb/facts/*.pl tanpa Prolog (hanya kb.py yang boleh memakai Prolog).

Pemeriksaan:
  1. setiap fakta punya source/3 yang persis sama, dan setiap source/3 punya faktanya;
  2. file di source/3 ada (relatif ke vendor/ctjs) dan nomor barisnya dalam rentang;
  3. tidak ada fakta ganda (di file yang sama maupun berbeda);
  4. tidak ada removed_class(C) sekaligus class(C)/owner C; removed_method(C, M) sekaligus
     method(C, M, ...); removed_trigger(T) sekaligus trigger(T, ...);
  5. extends/2, trigger/2, returns/3 (tipe), callback_arg/4 (tipe) menunjuk owner yang ada.
     Owner = class/1, atau apa pun yang punya method/4 atau extends/2 sebagai subjek
     (kelas trigger, CTWrapper, 'Luar.Dalam' tidak diekspos sebagai class/1; lihat T11);
  6. returns(C, M, _) punya method(C, M, ...);
  7. method/4: Min <= Max, Max boleh `inf`;
  8. complete_owner(C): C owner, dan semua parent (extends/2) juga complete_owner.

Pemakaian: python scripts/validate_kb.py   (exit 1 jika ada pelanggaran)
"""

from __future__ import annotations

import sys
from collections import Counter
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(ROOT / "src"))
from kbs.config import CTJS_DIR  # noqa: E402

FACTS_DIR = ROOT / "kb" / "facts"
ARITY = {
    "class": 1, "global": 1, "extends": 2, "method": 4, "returns": 3, "trigger": 2, "callback_arg": 4,
    "external_type": 1, "removed_class": 2, "removed_method": 3, "removed_trigger": 2, "complete_owner": 1,
    "closed_world": 1, "custom_trigger_class": 1,
}

Term = tuple  # (functor, [args]) ; arg = str | Term


def _parse(s: str, i: int):
    """Parse satu term mulai dari s[i]; kembalikan (term, posisi berikutnya)."""
    while s[i] == " ":
        i += 1
    if s[i] == "'":
        j = i + 1
        out = []
        while s[j] != "'" or s[j + 1:j + 2] == "'":
            if s[j] == "'":
                j += 1
            out.append(s[j])
            j += 1
        name, i = "".join(out), j + 1
    else:
        j = i
        while j < len(s) and (s[j].isalnum() or s[j] in "_-."):
            j += 1
        name, i = s[i:j], j
        # titik di akhir fakta bukan bagian atom
        if name.endswith(".") and (i >= len(s) or s[i] in "\n"):
            name, i = name[:-1], i - 1
    if i < len(s) and s[i] == "(":
        args = []
        i += 1
        while True:
            a, i = _parse(s, i)
            args.append(a)
            while s[i] == " ":
                i += 1
            if s[i] == ",":
                i += 1
                continue
            if s[i] == ")":
                return (name, args), i + 1
            raise ValueError(f"tak terduga {s[i]!r} di {s!r}")
    return name, i


def parse_fact(line: str) -> Term:
    line = line.strip()
    if not line.endswith("."):
        raise ValueError(f"fakta tanpa titik: {line!r}")
    term, i = _parse(line[:-1] + "\n", 0)
    if line[:-1][i:].strip():
        raise ValueError(f"sisa teks setelah term: {line!r}")
    return term


def render(t) -> str:
    if isinstance(t, tuple):
        return f"{t[0]}({', '.join(render(a) for a in t[1])})"
    return t


def load(facts_dir: Path) -> tuple[list[tuple[Term, str, int]], list[tuple[Term, str, str, int, str, int]], list[str]]:
    facts, sources, problems = [], [], []
    for path in sorted(facts_dir.glob("*.pl")):
        for no, raw in enumerate(path.read_text(encoding="utf-8").splitlines(), start=1):
            if not raw.strip() or raw.lstrip().startswith(("%", ":-")):
                continue
            where = f"{path.name}:{no}"
            try:
                t = parse_fact(raw)
            except (ValueError, IndexError) as e:
                problems.append(f"{where}: tidak bisa diparse ({e})")
                continue
            if t[0] == "source":
                fact, file, line = t[1]
                sources.append((fact, file, line, where))
            elif t[0] in ARITY:
                if len(t[1]) != ARITY[t[0]]:
                    problems.append(f"{where}: {t[0]} harus berarity {ARITY[t[0]]}")
                facts.append((t, where))
            else:
                problems.append(f"{where}: predikat tak dikenal {t[0]}")
    return facts, sources, problems


def validate(facts_dir: Path = FACTS_DIR, source_root: Path = CTJS_DIR) -> list[str]:
    facts, sources, problems = load(facts_dir)

    # 3. fakta ganda
    counts = Counter(render(t) for t, _ in facts)
    for f, n in counts.items():
        if n > 1:
            where = ", ".join(w for t, w in facts if render(t) == f)
            problems.append(f"fakta ganda ({n}x): {f} [{where}]")

    # 1-2. source
    by_fact = {render(t): w for t, w in facts}
    src_facts = {}
    line_cache: dict[str, int | None] = {}
    for fact, file, line, where in sources:
        key = render(fact)
        src_facts.setdefault(key, []).append(where)
        if key not in by_fact:
            problems.append(f"{where}: source tanpa fakta: {key}")
        if file not in line_cache:
            p = source_root / file
            line_cache[file] = len(p.read_text(encoding="utf-8").splitlines()) if p.is_file() else None
        n = line_cache[file]
        if n is None:
            problems.append(f"{where}: file sumber tidak ada: {file}")
        elif not line.isdigit() or not 1 <= int(line) <= n:
            problems.append(f"{where}: baris {line} di luar rentang {file} (1..{n})")
    for key, where in by_fact.items():
        if key not in src_facts:
            problems.append(f"{where}: fakta tanpa source/3: {key}")

    # indeks
    def args(pred):
        return [(t[1], w) for t, w in facts if t[0] == pred]

    classes = {a[0] for a, _ in args("class")}
    owners = classes | {a[0] for a, _ in args("method")} | {a[0] for a, _ in args("extends")}
    external = {a[0] for a, _ in args("external_type")}
    methods = {(a[0], a[1]) for a, _ in args("method")}
    triggers = {a[0] for a, _ in args("trigger")}
    parents: dict[str, list[str]] = {}
    for a, _ in args("extends"):
        parents.setdefault(a[0], []).append(a[1])
    complete = {a[0] for a, _ in args("complete_owner")}

    # 4. konflik removed_*
    for a, w in args("removed_class"):
        if a[0] in owners:
            problems.append(f"{w}: removed_class({a[0]}) padahal {a[0]} masih ada (class/method/extends)")
    for a, w in args("removed_method"):
        if (a[0], a[1]) in methods:
            problems.append(f"{w}: removed_method({a[0]}, {a[1]}) padahal method/4-nya masih ada")
    for a, w in args("removed_trigger"):
        if a[0] in triggers:
            problems.append(f"{w}: removed_trigger({a[0]}) padahal trigger/2-nya masih ada")

    # 5-6. rujukan
    for a, w in args("extends"):
        if a[1] not in owners:
            problems.append(f"{w}: extends({a[0]}, {a[1]}) menunjuk owner yang tidak ada")
    for a, w in args("trigger"):
        if a[1] not in owners:
            problems.append(f"{w}: trigger({a[0]}, {a[1]}) menunjuk kelas trigger yang tidak ada")
    for a, w in args("returns"):
        if a[2] not in owners:
            problems.append(f"{w}: returns({a[0]}, {a[1]}, {a[2]}) menunjuk tipe yang tidak ada")
        if (a[0], a[1]) not in methods:
            problems.append(f"{w}: returns({a[0]}, {a[1]}, _) tanpa method/4")
    for a, w in args("external_type"):
        if a[0] in owners:
            problems.append(f"{w}: external_type({a[0]}) bertabrakan dengan owner CTJS")
    for a, w in args("callback_arg"):
        if a[0] not in triggers:
            problems.append(f"{w}: callback_arg untuk trigger tak dikenal {a[0]}")
        if a[3] not in owners and a[3] not in external:
            problems.append(f"{w}: callback_arg tipe {a[3]} tidak ada")

    # 7. rentang argumen
    for a, w in args("method"):
        lo, hi = a[2], a[3]
        if not lo.isdigit() or not (hi.isdigit() or hi == "inf"):
            problems.append(f"{w}: Min/Max bukan bilangan/inf: {a}")
        elif hi != "inf" and int(lo) > int(hi):
            problems.append(f"{w}: Min > Max: method({', '.join(a)})")

    # 8. complete_owner
    for a, w in args("complete_owner"):
        c = a[0]
        if c not in owners:
            problems.append(f"{w}: complete_owner({c}) untuk owner yang tidak ada")
        bad = [p for p in parents.get(c, []) if p not in complete]
        if bad:
            problems.append(f"{w}: complete_owner({c}) padahal parent {bad} tidak complete")
    return problems


def main() -> int:
    if not (CTJS_DIR / "src").exists():
        print("vendor/ctjs belum ada; jalankan scripts/fetch_ctjs.sh", file=sys.stderr)
        return 1
    problems = validate()
    for p in problems:
        print(p)
    facts, _, _ = load(FACTS_DIR)
    print(f"{len(facts)} fakta diperiksa, {len(problems)} pelanggaran", file=sys.stderr)
    return 1 if problems else 0


if __name__ == "__main__":
    sys.exit(main())
