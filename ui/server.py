"""Antarmuka web lokal untuk KBS-CTJS: cek kode, jelajahi hasil eksperimen, lihat metrik.

    PYTHONPATH=src python ui/server.py                     # http://127.0.0.1:8000, hasil dari results/full
    PYTHONPATH=src python ui/server.py --results results/pilot --port 8080

Hanya pustaka standar Python. Server hanya mendengar 127.0.0.1. Kode yang dicek tidak pernah dijalankan:
hanya `node --check` dan rule engine (lewat kbs.pipeline.evaluate_code -> kbs.kb).
File ini sengaja di luar src/kbs/ agar tidak mengubah hash kode di manifest hasil (kbs.provenance).
"""

from __future__ import annotations

import argparse
import csv
import json
import sys
from http.server import BaseHTTPRequestHandler, HTTPServer
from pathlib import Path
from urllib.parse import parse_qs, urlparse

ROOT = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(ROOT / "src"))

from kbs import config  # noqa: E402
from kbs.pipeline import _status, evaluate_code, format_issue  # noqa: E402
from kbs.verdict import Status  # noqa: E402

UI_DIR = Path(__file__).resolve().parent
INDEX_HTML = UI_DIR / "index.html"
MAX_BODY = 200_000


def _inside(base: Path, rel: str) -> Path | None:
    """Path di bawah `base`, atau None jika keluar dari base (path traversal) atau tidak ada."""
    try:
        p = (base / rel).resolve()
        p.relative_to(base.resolve())
    except (ValueError, OSError):
        return None
    return p if p.is_file() else None


class Store:
    """Akses baca-saja ke kasus uji, folder hasil, source CTJS, dan contoh kode."""

    def __init__(self, results_dir: Path, cases_dir: Path, vendor_dir: Path,
                 example_dirs: dict[str, Path] | None = None) -> None:
        self.results_dir = Path(results_dir)
        self.cases_dir = Path(cases_dir)
        self.vendor_dir = Path(vendor_dir)
        self.example_dirs = example_dirs or {}
        self._index_cache: tuple[tuple, dict] | None = None

    def cases(self) -> list[dict]:
        out = []
        for f in sorted(self.cases_dir.glob("*.jsonl")):
            out += [json.loads(ln) for ln in f.read_text(encoding="utf-8").splitlines() if ln.strip()]
        return out

    def _result_files(self):
        for c in config.CONFIGS:
            for f in sorted((self.results_dir / c).glob("*.json")):
                case_id, _, run = f.stem.rpartition("_")
                yield case_id, c, run, f

    def index(self) -> dict:
        """Status per kasus/konfigurasi/run. Di-cache; dibangun ulang jika ada file hasil yang berubah."""
        files = list(self._result_files())
        key = tuple((str(f), f.stat().st_mtime_ns) for *_, f in files)
        if self._index_cache is None or self._index_cache[0] != key:
            self._index_cache = (key, self._build_index(files))
        return self._index_cache[1]

    def _build_index(self, files) -> dict:
        status: dict[str, dict[str, dict[str, str]]] = {}
        repaired: dict[str, list[str]] = {}  # llm_kbs: run yang memicu loop perbaikan (> 1 percobaan)
        model = None
        for case_id, c, run, f in files:
            r = json.loads(f.read_text(encoding="utf-8"))
            model = model or r.get("model")
            status.setdefault(case_id, {}).setdefault(c, {})[run] = r.get("final_status")
            if c == "llm_kbs" and len(r.get("attempts", [])) > 1:
                repaired.setdefault(case_id, []).append(run)
        return {"results_dir": str(self.results_dir), "model": model, "configs": list(config.CONFIGS),
                "cases": self.cases(), "status": status, "repaired": repaired}

    def result(self, case_id: str, config_name: str, run: str) -> dict | None:
        if config_name not in config.CONFIGS:
            return None
        for cid, c, r, f in self._result_files():
            if (cid, c, r) == (case_id, config_name, run):
                return json.loads(f.read_text(encoding="utf-8"))
        return None

    def metrics(self) -> dict:
        m = self.results_dir / "metrics.json"
        tables = {}
        for f in sorted((self.results_dir / "tables").glob("*.csv")):
            with f.open(encoding="utf-8", newline="") as fh:
                tables[f.stem] = list(csv.DictReader(fh))
        manifest = self.results_dir / "manifest.json"
        return {"metrics": json.loads(m.read_text(encoding="utf-8")) if m.is_file() else None,
                "tables": tables,
                "figures": sorted(p.name for p in (self.results_dir / "figures").glob("*.png")),
                "manifest": json.loads(manifest.read_text(encoding="utf-8")) if manifest.is_file() else None}

    def figure(self, name: str) -> bytes | None:
        if not name.endswith(".png"):
            return None
        p = _inside(self.results_dir / "figures", name)
        return p.read_bytes() if p else None

    def source(self, rel: str, line: int, radius: int = 6) -> dict | None:
        p = _inside(self.vendor_dir, rel)
        if p is None:
            return None
        lines = p.read_text(encoding="utf-8", errors="replace").splitlines()
        lo, hi = max(1, line - radius), min(len(lines), line + radius)
        return {"file": rel, "line": line, "lines": [[i, lines[i - 1]] for i in range(lo, hi + 1)]}

    def examples(self) -> list[dict]:
        out = []
        for group, d in self.example_dirs.items():
            for f in sorted(Path(d).glob("*.js")):
                out.append({"group": group, "name": f.stem, "code": f.read_text(encoding="utf-8")})
        return out


def serialize_check(ev: dict) -> dict:
    """Hasil evaluate_code -> JSON: status, verdict (+ jenis halusinasi), dan pesan perbaikan untuk LLM."""
    verdicts = []
    for v, h in zip(ev["verdict_objs"], ev["htypes"]):
        d = v.to_dict()
        d["hallucination_type"] = h
        verdicts.append(d)
    issues = [format_issue(v) for v in ev["verdict_objs"] if v.status is Status.UNSUPPORTED]
    if not ev["syntax_ok"]:
        issues.insert(0, f"- syntax error: {ev['syntax_error']}")
    return {"status": _status(ev), "syntax_ok": ev["syntax_ok"], "syntax_error": ev["syntax_error"],
            "custom_triggers": ev["custom_triggers"], "verdicts": verdicts, "issues": issues}


def make_checker(kb):
    def check(code: str) -> dict:
        return serialize_check(evaluate_code(code, kb))
    return check


def make_server(store: Store, checker, host: str = "127.0.0.1", port: int = 8000) -> HTTPServer:
    """Satu thread: pyswip memakai satu mesin Prolog, jadi pemeriksaan harus di thread pemanggil serve_forever."""
    class Handler(BaseHTTPRequestHandler):
        def log_message(self, fmt, *args):  # senyap; error tetap muncul lewat respons
            pass

        def _send(self, code: int, body: bytes, ctype: str) -> None:
            self.send_response(code)
            self.send_header("Content-Type", ctype)
            self.send_header("Content-Length", str(len(body)))
            self.send_header("Cache-Control", "no-store")
            self.end_headers()
            self.wfile.write(body)

        def _json(self, data, code: int = 200) -> None:
            self._send(code, json.dumps(data, ensure_ascii=False).encode("utf-8"), "application/json; charset=utf-8")

        def _missing(self) -> None:
            self._json({"error": "not found"}, 404)

        def do_GET(self):
            u = urlparse(self.path)
            q = {k: v[0] for k, v in parse_qs(u.query).items()}
            if u.path in ("/", "/index.html"):
                return self._send(200, INDEX_HTML.read_bytes(), "text/html; charset=utf-8")
            if u.path == "/api/index":
                return self._json(store.index())
            if u.path == "/api/result":
                r = store.result(q.get("case", ""), q.get("config", ""), q.get("run", ""))
                return self._json(r) if r is not None else self._missing()
            if u.path == "/api/metrics":
                return self._json(store.metrics())
            if u.path == "/api/figure":
                b = store.figure(q.get("name", ""))
                return self._send(200, b, "image/png") if b is not None else self._missing()
            if u.path == "/api/source":
                try:
                    s = store.source(q.get("file", ""), int(q.get("line", "0")))
                except ValueError:
                    s = None
                return self._json(s) if s is not None else self._missing()
            if u.path == "/api/examples":
                return self._json(store.examples())
            return self._missing()

        def do_POST(self):
            if urlparse(self.path).path != "/api/check":
                return self._missing()
            n = int(self.headers.get("Content-Length") or 0)
            if n <= 0 or n > MAX_BODY:
                return self._json({"error": "body kosong atau terlalu besar"}, 400)
            try:
                code = json.loads(self.rfile.read(n))["code"]
                if not isinstance(code, str):
                    raise TypeError
            except (ValueError, KeyError, TypeError):
                return self._json({"error": "butuh JSON {\"code\": \"...\"}"}, 400)
            try:
                return self._json(checker(code))
            except Exception as e:  # noqa: BLE001 - tampilkan ke pengguna, server tetap hidup
                return self._json({"error": f"{type(e).__name__}: {e}"}, 500)

    return HTTPServer((host, port), Handler)


def main(argv=None) -> int:
    ap = argparse.ArgumentParser(prog="python ui/server.py")
    ap.add_argument("--results", type=Path, default=config.RESULTS_DIR / "full")
    ap.add_argument("--cases", type=Path, default=config.TEST_CASES_DIR)
    ap.add_argument("--port", type=int, default=8000)
    args = ap.parse_args(argv)

    from kbs.kb import KnowledgeBase
    print("memuat knowledge base...", flush=True)
    kb = KnowledgeBase()
    store = Store(args.results, args.cases, config.CTJS_DIR,
                  {"jebakan (data/negative)": ROOT / "data" / "negative",
                   "referensi (data/reference)": ROOT / "data" / "reference"})
    httpd = make_server(store, make_checker(kb), port=args.port)
    print(f"KBS-CTJS UI: http://127.0.0.1:{httpd.server_address[1]}  (hasil: {args.results})  Ctrl+C untuk berhenti",
          flush=True)
    try:
        httpd.serve_forever()
    except KeyboardInterrupt:
        pass
    return 0


if __name__ == "__main__":
    sys.exit(main())
