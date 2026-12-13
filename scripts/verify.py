#!/usr/bin/env python3
"""Satu perintah untuk memeriksa seluruh pipeline, tanpa memanggil API.

    python scripts/verify.py                           # KB, kasus uji, konteks, test
    python scripts/verify.py --results results/pilot3  # + manifest dan hitung ulang verdict
    python scripts/verify.py --strict                  # juga gagal selama masih ada yang belum terbukti

PASS/FAIL = diperiksa mesin. UNPROVEN = belum bisa dibuktikan mesin (butuh manusia atau Minecraft).
Exit: 0 tanpa FAIL, 1 ada FAIL, 2 hanya dengan --strict jika masih ada UNPROVEN.
"""

from __future__ import annotations

import argparse
import json
import os
import shutil
import subprocess
import sys
import tempfile
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
sys.path[:0] = [str(ROOT / "src"), str(ROOT / "eval")]

import evaluate  # noqa: E402
from kbs import config, provenance  # noqa: E402
from kbs.context import stale_cases  # noqa: E402
from kbs.kb import KnowledgeBase  # noqa: E402
from kbs.llm import DeepSeekBackend, MockBackend, NanoGPTBackend  # noqa: E402
from kbs.run import load_cases  # noqa: E402

EXTRACTORS = ("extract_globals", "extract_methods", "extract_triggers", "build_migration")
failed: list[str] = []


def report(ok: bool, name: str, detail: str = "") -> None:
    print(f"{'PASS' if ok else 'FAIL'}  {name}" + (f": {detail}" if detail else ""))
    if not ok:
        failed.append(name)


def run(cmd: list[str], cwd: Path = ROOT) -> tuple[bool, str]:
    """(berhasil, baris keluaran terakhir)."""
    r = subprocess.run(cmd, cwd=cwd, capture_output=True, text=True, encoding="utf-8", errors="replace",
                       env={**os.environ, "PYTHONIOENCODING": "utf-8"})
    lines = (r.stdout + r.stderr).strip().splitlines()
    return r.returncode == 0, lines[-1] if lines else ""


def check_source() -> None:
    git = ["git", "-C", str(config.CTJS_DIR)]
    head = subprocess.run([*git, "rev-parse", "HEAD"], capture_output=True, text=True)
    dirty = subprocess.run([*git, "status", "--porcelain"], capture_output=True, text=True).stdout.strip()
    report(head.returncode == 0 and head.stdout.startswith(config.CTJS_COMMIT) and not dirty,
           "source CTJS di commit beku dan tidak diubah", config.CTJS_COMMIT)


def check_kb_regenerates() -> None:
    """Jalankan ulang ekstraktor pada salinan, lalu bandingkan dengan KB di repo."""
    name = "KB bisa dibuat ulang dari source"
    with tempfile.TemporaryDirectory() as tmp:
        t = Path(tmp)
        for d in ("src", "scripts", "kb"):
            shutil.copytree(ROOT / d, t / d)
        shutil.copytree(config.CTJS_DIR, t / "vendor" / "ctjs", ignore=shutil.ignore_patterns(".git"))
        for script in EXTRACTORS:
            ok, last = run([sys.executable, f"scripts/{script}.py"], cwd=t)
            if not ok:
                report(False, name, f"{script}: {last}")
                return
        files = [*(f"kb/facts/{p.name}" for p in (ROOT / "kb" / "facts").glob("*.pl")),
                 "kb/migration_skipped.md", "kb/signatures.json"]
        diff = [f for f in files
                if (t / f).read_bytes().replace(b"\r\n", b"\n") != (ROOT / f).read_bytes().replace(b"\r\n", b"\n")]
    report(not diff, name, f"beda: {diff}" if diff else f"{len(files)} file identik")


def check_results(results: Path, kb) -> None:
    manifest = results / provenance.MANIFEST
    if manifest.exists():
        old = json.loads(manifest.read_text(encoding="utf-8"))["fingerprint"]
        cls = {"deepseek": DeepSeekBackend, "nanogpt": NanoGPTBackend}.get(old["backend"])
        backend = cls(model=old["model"], base_url=old["base_url"]) if cls else MockBackend()
        current = provenance.fingerprint(backend, config.TEST_CASES_DIR)
        changed = [k for k in current if current[k] != old.get(k)]
        report(not changed, f"{results}: dihasilkan oleh setup sekarang", f"beda: {changed}" if changed else "")
    else:
        report(False, f"{results}: asal-usul tercatat", f"tidak ada {provenance.MANIFEST}")
    count, problems = provenance.replay(results, kb)
    report(count > 0 and not problems, f"{results}: verdict sama saat dihitung ulang",
           "; ".join(problems[:3]) if problems else f"{count} hasil")


def unproven(kb) -> list[str]:
    cases = load_cases(config.TEST_CASES_DIR)
    todo = []
    unreviewed = sum(not c.get("reviewed_by") for c in cases)
    if unreviewed:
        todo.append(f"{unreviewed}/{len(cases)} kasus uji belum di-review manusia (reviewed_by kosong)")
    todo.append("label jebakan data/negative ditulis agen (docs/HANDOFF.md): presisi/recall verifier belum "
                "jadi bukti sampai diperiksa manusia")
    todo.append("tidak ada kode yang dijalankan di Minecraft: SUCCESS berarti 'tidak ada kesalahan terbukti', "
                "bukan 'berfungsi'")
    todo.append("usage pada objek yang tipenya tidak diketahui (mis. argumen callback) diputus UNRESOLVED "
                "dan tidak menggagalkan kode")
    return todo


def main(argv: list[str] | None = None) -> int:
    ap = argparse.ArgumentParser()
    ap.add_argument("--results", type=Path, action="append", default=[], help="folder hasil (boleh diulang)")
    ap.add_argument("--strict", action="store_true")
    ap.add_argument("--no-tests", action="store_true")
    args = ap.parse_args(argv)

    check_source()
    check_kb_regenerates()
    report(*_named("setiap fakta KB punya sumber", "scripts/validate_kb.py"))
    report(*_named("kasus uji konsisten dengan KB", "scripts/check_cases.py"))
    if not args.no_tests:
        ok, last = run([sys.executable, "-m", "pytest", "-q", "-p", "no:cacheprovider"])
        report(ok, "unit test", last)

    kb = KnowledgeBase()
    stale = stale_cases(load_cases(config.TEST_CASES_DIR), kb)
    report(not stale, "data/context sesuai KB sekarang", f"basi: {stale}" if stale else "")
    print(f"INFO  solusi referensi: {evaluate.reference_false_positives(kb, ROOT / 'data' / 'reference')}")
    print(f"INFO  verifier vs label jebakan: {evaluate.verifier_gold(kb, ROOT / 'data' / 'negative')}")
    for results in args.results:
        check_results(results, kb)

    todo = unproven(kb)
    for item in todo:
        print(f"UNPROVEN  {item}")
    print(f"\n{len(failed)} FAIL, {len(todo)} UNPROVEN")
    return 1 if failed else 2 if args.strict and todo else 0


def _named(name: str, script: str) -> tuple[bool, str, str]:
    ok, last = run([sys.executable, script])
    return ok, name, last


if __name__ == "__main__":
    sys.exit(main())
