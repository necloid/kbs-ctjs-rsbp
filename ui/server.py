"""Antarmuka web lokal untuk KBS-CTJS: cek kode, jelajahi hasil eksperimen, lihat metrik.

    PYTHONPATH=src python ui/server.py                     # http://127.0.0.1:8000, hasil dari results/full
    PYTHONPATH=src python ui/server.py --results results/pilot --port 8080
    PYTHONPATH=src python ui/server.py --baseline results/full_v1    # metrik dibandingkan dengan run lama

Hanya pustaka standar Python. Server hanya mendengar 127.0.0.1. Kode yang dicek tidak pernah dijalankan:
hanya `node --check` dan rule engine (lewat kbs.pipeline.evaluate_code -> kbs.kb).
File ini sengaja di luar src/kbs/ agar tidak mengubah hash kode di manifest hasil (kbs.provenance).
"""

from __future__ import annotations

import argparse
import csv
import json
import re
import sys
from http.server import BaseHTTPRequestHandler, HTTPServer
from pathlib import Path
from urllib.parse import parse_qs, urlparse

ROOT = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(ROOT / "src"))

from kbs import config  # noqa: E402
from kbs.pipeline import CTJS_UNRESOLVED_REASONS, _status, evaluate_code, format_issue  # noqa: E402
from kbs.kb import KnowledgeBase  # noqa: E402  (hanya _format_signature; tidak menyentuh Prolog)
from kbs.verdict import Status  # noqa: E402

UI_DIR = Path(__file__).resolve().parent
INDEX_HTML = UI_DIR / "index.html"
MAX_BODY = 200_000
SIGNATURES = ROOT / "kb" / "signatures.json"
RULES_PL = ROOT / "kb" / "rules.pl"
_METHOD_FACT = re.compile(r"^method\((?:'((?:[^']|'')*)'|([^,']+)),")


class Signer:
    """Tanda tangan resmi (kb/signatures.json) untuk member yang ditemukan KB.

    Owner diambil dari fakta method(Owner, M, ...) di bukti verdict, jadi member warisan dan modifier trigger
    memakai owner tempat member itu benar-benar dideklarasikan.
    """

    def __init__(self, path: Path = SIGNATURES) -> None:
        self.data = json.loads(Path(path).read_text(encoding="utf-8")) if Path(path).is_file() else {}

    def lines(self, verdict: dict) -> list[str]:
        member = (verdict.get("usage") or {}).get("member")
        for ev in reversed(verdict.get("evidence") or []):
            m = _METHOD_FACT.match(ev.get("fact", ""))
            if m and member:
                owner = (m.group(1) or "").replace("''", "'") or m.group(2)
                sigs = self.data.get(owner, {}).get(member)
                if sigs:
                    return [f"{owner}.{KnowledgeBase._format_signature(member, x)}" for x in sigs]
        return []


def enrich(verdicts: list[dict], signer: Signer | None = None) -> list[dict]:
    """Tambahkan tanda tangan resmi (jika ada signer) dan jejak inferensi ke setiap putusan."""
    clauses = rule_clauses()
    for v in verdicts:
        if signer:
            v["signature"] = signer.lines(v)
        v["explanation"] = explain(v, clauses)
    return verdicts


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
                 example_dirs: dict[str, Path] | None = None, context_dir: Path | None = None,
                 baseline_dir: Path | None = None, signer: Signer | None = None) -> None:
        self.results_dir = Path(results_dir)
        self.cases_dir = Path(cases_dir)
        self.vendor_dir = Path(vendor_dir)
        self.example_dirs = example_dirs or {}
        self.context_dir = Path(context_dir) if context_dir else None
        self.baseline_dir = Path(baseline_dir) if baseline_dir else None
        self.signer = signer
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
                res = json.loads(f.read_text(encoding="utf-8"))
                for a in res.get("attempts", []):
                    enrich(a.get("verdicts", []), self.signer)
                return res
        return None

    def context(self, case_id: str) -> str | None:
        """Konteks KB yang dikirim ke LLM untuk llm_context dan llm_kbs (data/context/<id>.txt)."""
        if self.context_dir is None or case_id not in {c["id"] for c in self.cases()}:
            return None
        p = _inside(self.context_dir, f"{case_id}.txt")
        return p.read_text(encoding="utf-8") if p else None

    def metrics(self) -> dict:
        m = self.results_dir / "metrics.json"
        tables = {}
        for f in sorted((self.results_dir / "tables").glob("*.csv")):
            with f.open(encoding="utf-8", newline="") as fh:
                tables[f.stem] = list(csv.DictReader(fh))
        manifest = self.results_dir / "manifest.json"
        base = self.baseline_dir / "metrics.json" if self.baseline_dir else None
        baseline = ({"dir": str(self.baseline_dir), "metrics": json.loads(base.read_text(encoding="utf-8"))}
                    if base and base.is_file() and self.baseline_dir.resolve() != self.results_dir.resolve() else None)
        return {"metrics": json.loads(m.read_text(encoding="utf-8")) if m.is_file() else None,
                "baseline": baseline,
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


# ------------------------------------------------------------------ penjelasan inferensi
# Urutan klausa rule/6 di kb/rules.pl. verdict/6 memakai aturan pertama yang berlaku (cut), jadi aturan
# sebelum yang terpicu pasti gagal dibuktikan, dan aturan sesudahnya tidak dicoba.
RULE_ORDER = [
    ("R0", "Java mentah, owner tak diketahui, atau global non-CTJS"),
    ("R2", "API dihapus atau berganti nama di CTJS 3.x"),
    ("R7", "identifier global (kelas/objek)"),
    ("R4", "nama trigger"),
    ("R5", "modifier milik kelas trigger"),
    ("R1", "member ada di kelas atau superkelasnya"),
    ("R3", "jumlah argumen sesuai signature"),
    ("R6", "member tak dikenal, owner lengkap"),
    ("R6'", "member tak dikenal, owner tidak lengkap"),
    ("R0*", "tidak ada aturan yang berlaku"),
]


def _split_args(s: str) -> list[str]:
    out, depth, cur, q = [], 0, "", False
    for ch in s:
        if ch == "'":
            q = not q
        if not q and ch in "([":
            depth += 1
        elif not q and ch in ")]":
            depth -= 1
        if ch == "," and depth == 0 and not q:
            out.append(cur.strip())
            cur = ""
        else:
            cur += ch
    if cur.strip():
        out.append(cur.strip())
    return [a[1:-1].replace("''", "'") if len(a) > 1 and a[0] == a[-1] == "'" else a for a in out]


def parse_fact(fact: str) -> tuple[str, list[str]]:
    m = re.match(r"^\s*([a-z_]\w*)\((.*)\)\s*$", fact or "", re.S)
    return (m.group(1), _split_args(m.group(2))) if m else (fact, [])


def _range(lo: str, hi: str) -> str:
    if hi == "inf":
        return f"minimal {lo} argumen"
    return f"{lo} argumen" if lo == hi else f"{lo}–{hi} argumen"


def fact_text(fact: str) -> str:
    """Arti satu fakta KB dalam kalimat biasa."""
    f, a = parse_fact(fact)
    repl = lambda y: "tanpa pengganti" if y == "none" else f"diganti {y}"  # noqa: E731
    texts = {
        "class": lambda: f"{a[0]} adalah kelas/objek CTJS",
        "global": lambda: f"{a[0]} adalah identifier global yang dikenal",
        "extends": lambda: f"{a[0]} mewarisi {a[1]}",
        "method": lambda: f"{a[0]} mendeklarasikan {a[1]} dengan {_range(a[2], a[3])}",
        "trigger": lambda: f'"{a[0]}" adalah trigger bawaan dengan kelas {a[1]}',
        "custom_trigger": lambda: f'"{a[0]}" didaftarkan sebagai custom trigger di kode ini',
        "custom_trigger_class": lambda: f"custom trigger memakai kelas {a[0]}",
        "removed_class": lambda: f"kelas {a[0]} dihapus di CTJS 3.x, {repl(a[1])}",
        "removed_method": lambda: f"{a[0]}.{a[1]} dihapus di CTJS 3.x, {repl(a[2])}",
        "removed_trigger": lambda: f'trigger "{a[0]}" dihapus di CTJS 3.x, {repl(a[1])}',
        "complete_owner": lambda: f"semua member publik {a[0]} sudah tercatat (dunia tertutup)",
        "closed_world": lambda: f"daftar {'global' if a[0] == 'globals' else 'trigger'} dianggap lengkap (dunia tertutup)",
    }
    try:
        return texts[f]() if f in texts else fact
    except IndexError:
        return fact


def _conclusion(v: dict) -> str:
    u, reason = v.get("usage") or {}, str(v.get("reason") or "")
    owner, member, n = u.get("owner") or "?", u.get("member") or "?", u.get("arg_count")
    methods = [parse_fact(e.get("fact", ""))[1] for e in v.get("evidence") or []
               if parse_fact(e.get("fact", ""))[0] == "method"]
    decl = methods[-1] if methods else None
    hops = sum(1 for e in v.get("evidence") or [] if parse_fact(e.get("fact", ""))[0] == "extends")
    repl = v.get("replacement")
    given = "akses properti" if n is None else f"{n} argumen"
    if reason.startswith("arg_count") and decl:
        return (f"{member} ada pada {decl[0]}, tetapi menerima {_range(decl[2], decl[3])}; kode memberi {given}. "
                "Jadi pemanggilan ini tidak sesuai signature.")
    texts = {
        "member_found": lambda: (f"{member} ditemukan pada {decl[0] if decl else owner}"
                                 + (f" (lewat {hops} langkah pewarisan dari {owner})" if hops else "")
                                 + (f"; kode memberi {given}, sesuai signature ({_range(decl[2], decl[3])})." if decl else ".")),
        "modifier_found": lambda: f".{member}() adalah member kelas trigger {decl[0] if decl else ''}, jadi boleh dirantai.",
        "unknown_modifier": lambda: f".{member}() tidak ada pada kelas trigger \"{owner}\" maupun superkelasnya.",
        "unknown_member": lambda: (f"{owner} dan semua superkelasnya punya daftar member lengkap, dan {member} tidak ada di "
                                   "dalamnya. Karena dunia tertutup, ketiadaan berarti API ini dikarang."),
        "owner_incomplete": lambda: (f"{member} tidak ditemukan pada {owner}, tetapi daftar member {owner} tidak lengkap. "
                                     "Ketiadaan bukti tidak cukup untuk menolak."),
        "unknown_owner": lambda: "Tipe objek di depan titik tidak bisa ditentukan dari kode, jadi member tidak bisa dicek.",
        "external_global": lambda: f"{owner} adalah global non-CTJS (JS/Java), di luar cakupan KB.",
        "java_access": lambda: "Akses Java mentah lewat paket; KB hanya mencakup API CTJS.",
        "removed_class": lambda: f"Kelas {owner if u.get('kind') == 'call' else member} sudah dihapus di CTJS 3.x"
                                 + (f"; pengganti akhirnya {repl}." if repl else "; tidak ada pengganti."),
        "removed_method": lambda: f"{member} sudah dihapus di CTJS 3.x" + (f"; pengganti akhirnya {repl}." if repl else "; tidak ada pengganti."),
        "removed_trigger": lambda: f'Trigger "{member}" sudah dihapus' + (f"; pengganti akhirnya {repl}." if repl else "; tidak ada pengganti."),
        "known_class": lambda: f"{member} tercatat sebagai kelas CTJS.",
        "known_global": lambda: f"{member} tercatat sebagai global yang dikenal.",
        "unknown_global": lambda: f"{member} tidak ada di daftar kelas/global, dan daftar itu dianggap lengkap.",
        "builtin_trigger": lambda: f'"{member}" adalah trigger bawaan CTJS.',
        "custom_trigger": lambda: f'"{member}" adalah custom trigger yang didaftarkan di kode yang sama.',
        "unknown_trigger": lambda: f'"{member}" bukan trigger bawaan maupun custom, dan daftar trigger dianggap lengkap.',
        "no_rule_applies": lambda: "Tidak ada aturan yang bisa membuktikan benar atau salah.",
    }
    return texts[reason]() if reason in texts else reason


_HEAD_KIND = {"call": "rule(call(", "chain": "rule(chain(", "trigger": "rule(trigger(",
              "class_ref": "rule(class_ref(", "java_access": "rule(java_access("}


def rule_clauses(path: Path = RULES_PL) -> list[dict]:
    """Klausa rule/6 dari kb/rules.pl: teks, baris awal."""
    if not Path(path).is_file():
        return []
    lines = Path(path).read_text(encoding="utf-8").splitlines()
    out, i = [], 0
    while i < len(lines):
        if lines[i].startswith("rule("):
            j = i
            while not lines[j].rstrip().endswith(".") and j + 1 < len(lines):
                j += 1
            out.append({"line": i + 1, "text": "\n".join(lines[i:j + 1])})
            i = j
        i += 1
    return out


def find_clause(clauses: list[dict], v: dict) -> dict | None:
    reason = str(v.get("reason") or "")
    key = "arg_count(" if reason.startswith("arg_count") else reason
    head = _HEAD_KIND.get((v.get("usage") or {}).get("kind"), "")
    hits = [c for c in clauses if key and key in c["text"]]
    if reason == "no_rule_applies":
        hits = [c for c in clauses if c["text"].startswith("rule(_")]
    exact = [c for c in hits if head and c["text"].startswith(head)]
    return (exact or hits or [None])[0]


def explain(v: dict, clauses: list[dict] | None = None) -> dict:
    """Jejak inferensi satu putusan: kueri, urutan aturan, fakta bukti, klausa yang terpicu, kesimpulan."""
    from kbs.kb import usage_term
    from kbs.verdict import ApiUsage

    u = v.get("usage") or {}
    try:
        query = usage_term(ApiUsage(kind=u.get("kind"), owner=u.get("owner"), member=u.get("member"),
                                    arg_count=u.get("arg_count"), line=u.get("line") or 0))
    except (ValueError, TypeError):
        query = "?"
    rule, reason = v.get("rule"), str(v.get("reason") or "")
    fired = "R0*" if rule == "R0" and reason == "no_rule_applies" else rule
    ids = [r for r, _ in RULE_ORDER]
    k = ids.index(fired) if fired in ids else -1
    order = [{"rule": r, "label": lbl, "state": "fired" if i == k else "failed" if i < k else "skipped"}
             for i, (r, lbl) in enumerate(RULE_ORDER)]
    status = v.get("status")
    htype = v.get("hallucination_type")
    return {
        "query": f"verdict({query}, Status, Reason, Pengganti, Aturan, Bukti)",
        "order": order,
        "facts": [{"fact": e.get("fact"), "text": fact_text(e.get("fact", "")), "file": e.get("file"),
                   "line": e.get("line")} for e in v.get("evidence") or []],
        "clause": find_clause(clauses if clauses is not None else rule_clauses(), v),
        "conclusion": _conclusion(v),
        "status": status,
        "hallucination": (None if status != "UNSUPPORTED" else
                          "outdated: API ini pernah ada lalu dihapus (aturan R2)" if htype == "outdated" else
                          "invented: API ini tidak pernah ada di CTJS"),
    }


def explain_status(check: dict) -> str:
    """Kenapa status akhir kode ini (mengikuti kbs.pipeline._status)."""
    vs = check.get("verdicts", [])
    bad = [v for v in vs if v["status"] == "UNSUPPORTED"]
    unres = [v for v in vs if v["status"] == "UNRESOLVED" and v.get("reason") in CTJS_UNRESOLVED_REASONS]
    if not check.get("syntax_ok"):
        return "FAILED karena kode gagal node --check (sintaks salah)."
    if bad:
        return (f"FAILED karena {len(bad)} pemakaian API dinyatakan UNSUPPORTED; satu saja sudah cukup untuk menolak "
                "kode dan mengirim pesan perbaikan ke LLM.")
    if unres:
        return (f"UNRESOLVED_API karena tidak ada yang UNSUPPORTED, tetapi {len(unres)} pemakaian API CTJS tidak bisa "
                "dibuktikan benar atau salah (bukti kurang).")
    return f"SUCCESS karena semua {len(vs)} pemakaian API terbukti atau berada di luar cakupan CTJS."


def serialize_check(ev: dict, signer: Signer | None = None) -> dict:
    """Hasil evaluate_code -> JSON: status, verdict (+ jenis halusinasi, tanda tangan), pesan perbaikan untuk LLM."""
    verdicts = []
    for v, h in zip(ev["verdict_objs"], ev["htypes"]):
        d = v.to_dict()
        d["hallucination_type"] = h
        verdicts.append(d)
    enrich(verdicts, signer)
    issues = [format_issue(v) for v in ev["verdict_objs"] if v.status is Status.UNSUPPORTED]
    if not ev["syntax_ok"]:
        issues.insert(0, f"- syntax error: {ev['syntax_error']}")
    out = {"status": _status(ev), "syntax_ok": ev["syntax_ok"], "syntax_error": ev["syntax_error"],
           "custom_triggers": ev["custom_triggers"], "verdicts": verdicts, "issues": issues}
    out["status_reason"] = explain_status(out)
    return out


def make_checker(kb, signer: Signer | None = None):
    def check(code: str) -> dict:
        return serialize_check(evaluate_code(code, kb), signer)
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
            if u.path == "/api/context":
                t = store.context(q.get("case", ""))
                return self._json({"case": q.get("case"), "text": t}) if t is not None else self._missing()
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
    ap.add_argument("--baseline", type=Path, default=config.RESULTS_DIR / "full_v1",
                    help="folder hasil lama sebagai pembanding metrik (diabaikan jika tidak ada)")
    ap.add_argument("--port", type=int, default=8000)
    args = ap.parse_args(argv)

    print("memuat knowledge base...", flush=True)
    kb = KnowledgeBase()
    signer = Signer()
    store = Store(args.results, args.cases, config.CTJS_DIR,
                  {"jebakan (data/negative)": ROOT / "data" / "negative",
                   "referensi (data/reference)": ROOT / "data" / "reference"},
                  context_dir=ROOT / "data" / "context", baseline_dir=args.baseline, signer=signer)
    httpd = make_server(store, make_checker(kb, signer), port=args.port)
    print(f"KBS-CTJS UI: http://127.0.0.1:{httpd.server_address[1]}  (hasil: {args.results})  Ctrl+C untuk berhenti",
          flush=True)
    try:
        httpd.serve_forever()
    except KeyboardInterrupt:
        pass
    return 0


if __name__ == "__main__":
    sys.exit(main())
