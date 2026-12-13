"""CLI eksperimen (T34).

    python -m kbs.run --config llm_kbs --cases data/test_cases --runs 3 --backend mock
    python -m kbs.run --config all --cases data/test_cases --runs 1 --ids event-01,render-02 --backend nanogpt --yes

Backend berbayar (`deepseek`, `nanogpt`) memanggil API eksternal: tanpa `--yes` CLI hanya mencetak
estimasi jumlah panggilan. Hasil yang sudah ada dilewati kecuali `--force` (bisa dilanjutkan).
"""

from __future__ import annotations

import argparse
import json
import sys
from pathlib import Path

from . import config
from .context import stale_cases
from .pipeline import result_path, run_case, save_result
from .provenance import fingerprint, record_run

PAID_BACKENDS = ("deepseek", "nanogpt")


def load_cases(path: Path, ids: list[str] | None = None) -> list[dict]:
    files = sorted(path.glob("*.jsonl")) if path.is_dir() else [path]
    cases = []
    for f in files:
        for line in f.read_text(encoding="utf-8").splitlines():
            if line.strip():
                cases.append(json.loads(line))
    if ids:
        wanted = set(ids)
        cases = [c for c in cases if c["id"] in wanted]
        missing = wanted - {c["id"] for c in cases}
        if missing:
            raise SystemExit(f"kasus tidak ditemukan: {sorted(missing)}")
    return cases


def estimate_calls(n_cases: int, configs: list[str], runs: int, max_repairs: int = config.MAX_REPAIRS) -> tuple[int, int]:
    base = n_cases * runs * len(configs)
    extra = n_cases * runs * max_repairs * sum(c == "llm_kbs" for c in configs)
    return base, base + extra


def main(argv: list[str] | None = None) -> int:
    ap = argparse.ArgumentParser(prog="python -m kbs.run")
    ap.add_argument("--config", default="all", help="llm_only | llm_context | llm_kbs | all")
    ap.add_argument("--cases", type=Path, default=config.TEST_CASES_DIR)
    ap.add_argument("--ids", default="", help="daftar id kasus dipisah koma (default: semua)")
    ap.add_argument("--runs", type=int, default=config.RUNS_PER_CASE)
    ap.add_argument("--backend", choices=["mock", "deepseek", "nanogpt"], default="mock")
    ap.add_argument("--out", type=Path, default=config.RESULTS_DIR)
    ap.add_argument("--force", action="store_true", help="tulis ulang hasil yang sudah ada")
    ap.add_argument("--yes", action="store_true", help="izinkan panggilan API berbayar (backend deepseek/nanogpt)")
    args = ap.parse_args(argv)

    configs = list(config.CONFIGS) if args.config == "all" else [args.config]
    for c in configs:
        if c not in config.CONFIGS:
            raise SystemExit(f"konfigurasi tidak dikenal: {c}")
    cases = load_cases(args.cases, [i for i in args.ids.split(",") if i])
    todo = [(case, c, r) for case in cases for c in configs for r in range(1, args.runs + 1)
            if args.force or not result_path(args.out, case["id"], c, r).exists()]
    lo, hi = estimate_calls(len({t[0]["id"] for t in todo}), configs, args.runs)
    print(f"{len(todo)} run akan dijalankan ({len(cases)} kasus x {configs} x {args.runs} run, "
          f"hasil yang sudah ada dilewati). Panggilan LLM: {lo}..{hi} (maks. dengan perbaikan).")
    if args.backend in PAID_BACKENDS and not args.yes:
        print(f"Backend {args.backend} berbayar: jalankan ulang dengan --yes setelah disetujui. (Panggilan yang "
              "sudah ada di results/_cache tidak dihitung ulang biayanya.)")
        return 2

    from . import llm
    from .kb import KnowledgeBase

    if args.backend in PAID_BACKENDS:
        from dotenv import load_dotenv

        load_dotenv(config.ROOT / ".env")  # env yang sudah di-set di shell tetap menang

    backends = {
        "mock": llm.MockBackend,
        "deepseek": llm.DeepSeekBackend,
        "nanogpt": llm.NanoGPTBackend,
    }
    backend = backends[args.backend]()
    kb = KnowledgeBase()
    if todo:
        stale = stale_cases([c for c in cases if any(t[1] != "llm_only" for t in todo)], kb)
        if stale:
            raise SystemExit(f"konteks basi di data/context untuk {stale}: KB/sinonim berubah sejak dibuat. "
                             "Hapus berkasnya agar dibuat ulang.")
        record_run(args.out, fingerprint(backend, args.cases))
    for i, (case, c, r) in enumerate(todo, start=1):
        res = run_case(case, c, r, backend, kb)
        path = save_result(res, args.out)
        print(f"[{i}/{len(todo)}] {case['id']} {c} run{r}: {res['final_status']} "
              f"({len(res['attempts'])} attempt) -> {path}")
    if args.backend in PAID_BACKENDS:
        print(f"Panggilan API nyata: {backend.api_calls} (sisanya dari cache)")
    return 0


if __name__ == "__main__":
    sys.exit(main())
