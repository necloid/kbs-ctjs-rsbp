"""Catatan asal-usul hasil eksperimen (manifest.json per folder hasil) dan pemeriksaan ulang verdict.

Manifest terpisah dari berkas hasil, jadi format di docs/CONTRACTS.md tidak berubah. Satu folder hasil
hanya boleh berisi satu setup: jika fingerprint berbeda, run ditolak. API key tidak pernah dicatat.
"""

from __future__ import annotations

import hashlib
import json
import subprocess
from datetime import datetime, timezone
from pathlib import Path

from . import config
from .llm import extract_code
from .pipeline import PROMPTS_DIR, _attempt_record, evaluate_code

MANIFEST = "manifest.json"


def _digest(files: list[Path]) -> str:
    """SHA-256 gabungan nama + isi; akhir baris dinormalkan agar sama di Windows dan Linux."""
    h = hashlib.sha256()
    for f in sorted(files, key=lambda p: p.name):
        h.update(f.name.encode("utf-8") + b"\0" + f.read_bytes().replace(b"\r\n", b"\n") + b"\0")
    return h.hexdigest()


def fingerprint(backend, cases_path: Path) -> dict:
    cases_path = Path(cases_path)
    facts = config.KB_RULES.parent / "facts"
    return {
        "ctjs_commit": config.CTJS_COMMIT,
        "backend": backend.name,
        "model": getattr(backend, "model", backend.name),
        "base_url": getattr(backend, "base_url", None),
        "temperature": config.TEMPERATURE,
        "max_repairs": config.MAX_REPAIRS,
        "kb_sha256": _digest([config.KB_RULES, *facts.glob("*.pl")]),
        "code_sha256": _digest(list(Path(__file__).parent.glob("*.py"))),
        "prompts_sha256": _digest(list(PROMPTS_DIR.glob("*.txt"))),
        "cases_sha256": _digest(list(cases_path.glob("*.jsonl")) if cases_path.is_dir() else [cases_path]),
    }


def _git(*args: str) -> str:
    r = subprocess.run(["git", *args], cwd=Path(__file__).parent, capture_output=True, text=True)
    return r.stdout.strip() if r.returncode == 0 else ""


def record_run(out: Path, current: dict) -> None:
    """Tambahkan catatan run ke manifest; tolak jika folder berisi hasil dari setup lain."""
    out = Path(out)
    path = out / MANIFEST
    if path.exists():
        data = json.loads(path.read_text(encoding="utf-8"))
        changed = [k for k in current if data["fingerprint"].get(k) != current[k]]
        if changed:
            raise SystemExit(f"{out} berisi hasil dari setup lain (beda: {', '.join(changed)}). Pakai --out baru.")
    elif any(out.glob("llm_*/*.json")):
        raise SystemExit(f"{out} berisi hasil tanpa {MANIFEST}: asal-usulnya tidak tercatat. Pakai --out baru.")
    else:
        data = {"fingerprint": current, "runs": []}
    data["runs"].append({"time": datetime.now(timezone.utc).isoformat(timespec="seconds"),
                         "git_commit": _git("rev-parse", "--short", "HEAD"),
                         "git_dirty": bool(_git("status", "--porcelain"))})
    out.mkdir(parents=True, exist_ok=True)
    path.write_text(json.dumps(data, indent=2), encoding="utf-8")


def replay(results_dir: Path, kb) -> tuple[int, list[str]]:
    """Hitung ulang verdict setiap attempt dari balasan LLM yang tersimpan, tanpa memanggil API."""
    files = sorted(Path(results_dir).glob("llm_*/*.json"))
    problems = []
    for f in files:
        for i, stored in enumerate(json.loads(f.read_text(encoding="utf-8"))["attempts"]):
            ev = evaluate_code(extract_code(stored["response"]), kb)
            fresh = json.loads(json.dumps(_attempt_record(ev, stored["response"])))
            diff = [k for k in fresh if fresh[k] != stored.get(k)]
            if diff:
                problems.append(f"{f.parent.name}/{f.name} attempt {i}: beda pada {', '.join(diff)}")
    return len(files), problems
