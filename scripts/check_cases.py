"""Periksa (dan isi `sources`) kasus uji, solusi referensi, dan kode jebakan (T41-T43).

    python scripts/check_cases.py               # periksa saja; exit 1 jika ada error
    python scripts/check_cases.py --fill        # isi/perbarui `sources` dari fakta KB lalu periksa

Pemeriksaan:
  kasus     field wajib, id unik, kategori dikenal; setiap simbol required/forbidden dikenal KB (simbol
            forbidden boleh tidak dikenal jika memang karangan: dicatat sebagai INFO); simbol required
            tidak boleh berstatus dihapus; setiap `sources` menunjuk file + baris yang ada di vendor/ctjs.
  referensi data/reference/<id>.js ada, lolos `node --check`, 0 UNSUPPORTED, dan task_correct.
  negatif   data/negative/<id>.js (jika ada): lolos `node --check`, minimal satu UNSUPPORTED, dan
            memakai minimal satu forbidden_api.
`sources` diisi otomatis dari source/3 fakta KB (yang sudah divalidasi T14 terhadap vendor/ctjs), jadi
tidak ada nomor baris yang ditulis dari ingatan. Sumber yang ditulis manual dipertahankan jika valid.
"""

from __future__ import annotations

import argparse
import json
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(ROOT / "src"))

from kbs import config  # noqa: E402
from kbs.apis import parse_api, task_correct  # noqa: E402
from kbs.extractor import extract  # noqa: E402
from kbs.pipeline import node_check  # noqa: E402
from kbs.verdict import Status  # noqa: E402

CATEGORIES = ["chat_basic", "event_handling", "trigger_choice", "rendering", "player_entity",
              "text_component", "control", "negative"]
REQUIRED_FIELDS = ["id", "category", "level", "request", "required_apis", "forbidden_apis", "trap", "sources",
                   "reviewed_by"]
CASES_DIR = ROOT / "data" / "test_cases"
REF_DIR = ROOT / "data" / "reference"
NEG_DIR = ROOT / "data" / "negative"


def load(cases_dir: Path = CASES_DIR) -> dict[Path, list[dict]]:
    out = {}
    for f in sorted(cases_dir.glob("*.jsonl")):
        out[f] = [json.loads(ln) for ln in f.read_text(encoding="utf-8").splitlines() if ln.strip()]
    return out


def source_ok(src: str) -> bool:
    file, _, line = src.rpartition(":")
    path = config.CTJS_DIR / file
    if not path.is_file() or not line.isdigit():
        return False
    n = int(line)
    return 1 <= n <= len(path.read_text(encoding="utf-8", errors="replace").splitlines())


def auto_sources(case: dict, kb) -> tuple[list[str], list[str]]:
    srcs, unknown = [], []
    for api in case["required_apis"] + case["forbidden_apis"]:
        for sym in parse_api(api):
            rows = kb.api_sources(sym.kind, sym.owner, sym.member)
            if not rows:
                unknown.append(str(sym))
            srcs += [f"{f}:{ln}" for f, ln in rows[:1]]  # satu bukti per simbol: deklarasi pertama
    return srcs, unknown


def is_removed(sym, kb) -> bool:
    return any(f.startswith("docs/") for f, _ in kb.api_sources(sym.kind, sym.owner, sym.member))


def evaluate(code: str, kb):
    ex = extract(code, kb)
    kb.assert_custom_triggers(ex.custom_triggers)
    try:
        return ex, kb.check_all(ex.usages)
    finally:
        kb.retract_custom_triggers()


def check(fill: bool = False, cases_dir: Path = CASES_DIR, ref_dir: Path = REF_DIR, neg_dir: Path = NEG_DIR,
          kb=None) -> tuple[list[str], list[str]]:
    if kb is None:
        from kbs.kb import KnowledgeBase
        kb = KnowledgeBase()
    errors, infos = [], []
    seen: set[str] = set()
    data = load(cases_dir)
    for path, cases in data.items():
        for case in cases:
            cid = case.get("id", "?")
            for fld in REQUIRED_FIELDS:
                if fld not in case:
                    errors.append(f"{cid}: field `{fld}` tidak ada")
            if cid in seen:
                errors.append(f"{cid}: id ganda")
            seen.add(cid)
            if case.get("category") not in CATEGORIES:
                errors.append(f"{cid}: kategori tidak dikenal {case.get('category')}")
            if case.get("level") not in (1, 2, 3):
                errors.append(f"{cid}: level harus 1-3")
            auto, unknown = auto_sources(case, kb)
            for sym in unknown:
                if any(str(s) == sym for a in case["required_apis"] for s in parse_api(a)):
                    errors.append(f"{cid}: required `{sym}` tidak dikenal KB")
                else:
                    infos.append(f"{cid}: forbidden `{sym}` tidak ada di KB (API karangan)")
            for api in case["required_apis"]:
                for sym in parse_api(api):
                    if is_removed(sym, kb):
                        errors.append(f"{cid}: required `{sym}` sudah dihapus")
            if fill:
                manual = [s for s in case.get("sources", []) if s not in auto and source_ok(s)]
                case["sources"] = list(dict.fromkeys(auto + manual))
            for s in case.get("sources", []):
                if not source_ok(s):
                    errors.append(f"{cid}: source tidak valid {s}")
            missing = [s for s in auto if s not in case.get("sources", [])]
            if missing:
                errors.append(f"{cid}: sources kurang {missing} (jalankan --fill)")

            ref = ref_dir / f"{cid}.js"
            if not ref.exists():
                errors.append(f"{cid}: solusi referensi {ref.relative_to(ROOT)} tidak ada")
            else:
                code = ref.read_text(encoding="utf-8")
                ok, err = node_check(code)
                if not ok:
                    errors.append(f"{cid}: referensi gagal node --check ({err})")
                ex, vs = evaluate(code, kb)
                for v in vs:
                    if v.status is Status.UNSUPPORTED:
                        u = v.usage
                        errors.append(f"{cid}: referensi UNSUPPORTED L{u.line} {u.kind} {u.owner}.{u.member} "
                                      f"({v.rule} {v.reason})")
                if not task_correct(case, ex.usages, kb):
                    errors.append(f"{cid}: referensi tidak memenuhi required/forbidden")
            neg = neg_dir / f"{cid}.js"
            if neg.exists():
                code = neg.read_text(encoding="utf-8")
                ok, err = node_check(code)
                if not ok:
                    errors.append(f"{cid}: kode jebakan gagal node --check ({err})")
                ex, vs = evaluate(code, kb)
                if not any(v.status is Status.UNSUPPORTED for v in vs):
                    errors.append(f"{cid}: kode jebakan tanpa UNSUPPORTED")
                if task_correct(case, ex.usages, kb):
                    errors.append(f"{cid}: kode jebakan justru task_correct")
        if fill:
            path.write_text("".join(json.dumps(c, ensure_ascii=False) + "\n" for c in cases), encoding="utf-8",
                            newline="\n")
    return errors, infos


def main(argv=None) -> int:
    ap = argparse.ArgumentParser()
    ap.add_argument("--fill", action="store_true", help="isi `sources` dari fakta KB")
    args = ap.parse_args(argv)
    errors, infos = check(fill=args.fill)
    n = sum(len(c) for c in load().values())
    for i in infos:
        print("INFO ", i)
    for e in errors:
        print("ERROR", e)
    print(f"{n} kasus, {len(errors)} error")
    return 1 if errors else 0


if __name__ == "__main__":
    sys.exit(main())
