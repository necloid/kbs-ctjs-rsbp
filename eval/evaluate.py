"""Menghitung metrik rencana proyek bagian 9 dari results/ + data/ (T60).

    python eval/evaluate.py                       # results/ -> results/metrics.json, tables/, figures/
    python eval/evaluate.py --results X --no-kb   # tanpa Prolog: lewati metrik yang butuh verifier

Definisi yang dipakai (dicatat juga di docs/PROGRESS.md):
  simbol CTJS     verdict selain reason java_access / unknown_owner (owner '?') / external_global
  hallucination   UNSUPPORTED / (VERIFIED + UNSUPPORTED) atas simbol CTJS; UNRESOLVED tidak dihitung (9)
  cakupan         (VERIFIED + UNSUPPORTED) / semua simbol CTJS, per level kasus
  task accuracy   per run: kasus dengan semua required_apis dan nol forbidden_apis / semua kasus;
                  dilaporkan untuk run 1 dan rata-rata semua run. Kode gagal sintaks dianggap salah.
  konsistensi     kasus yang task-correct-nya sama di semua run / kasus
  McNemar         exact (binomial) two-sided, run 1, llm_kbs vs tiap baseline
  bootstrap CI    95%, 1000 resampling kasus, seed 20251, untuk hallucination rate
Metrik llm_kbs juga dihitung pada attempt pertama (sebelum perbaikan): kunci `llm_kbs@first`.
"""

from __future__ import annotations

import argparse
import csv
import json
import math
import random
import sys
from collections import Counter, defaultdict
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(ROOT / "src"))

from kbs import config  # noqa: E402
from kbs.apis import task_correct  # noqa: E402
from kbs.verdict import ApiUsage  # noqa: E402

NON_CTJS_REASONS = {"java_access", "unknown_owner", "external_global"}
RULES = ["R2", "R3", "R4", "R5", "R6", "R7"]
STATUSES = ["SUCCESS", "UNRESOLVED_API", "VALIDATION_FAILED", "MAX_REPAIRS_EXCEEDED"]
SEED = 20251
N_BOOT = 1000


# ------------------------------------------------------------------ data

def load_results(results_dir: Path) -> list[dict]:
    out = []
    for cfg in config.CONFIGS:
        for f in sorted((Path(results_dir) / cfg).glob("*.json")):
            out.append(json.loads(f.read_text(encoding="utf-8")))
    return out


def load_cases(cases_dir: Path) -> dict[str, dict]:
    cases = {}
    for f in sorted(Path(cases_dir).glob("*.jsonl")):
        for ln in f.read_text(encoding="utf-8").splitlines():
            if ln.strip():
                c = json.loads(ln)
                cases[c["id"]] = c
    return cases


def is_ctjs(v: dict) -> bool:
    return v["reason"] not in NON_CTJS_REASONS


def usages_of(attempt: dict) -> list[ApiUsage]:
    return [ApiUsage(**v["usage"]) for v in attempt.get("verdicts", [])]


def views(results: list[dict]) -> dict[str, list[tuple[dict, dict]]]:
    """{nama tampilan: [(result, attempt yang dinilai)]}; llm_kbs@first = attempt pertama llm_kbs."""
    out: dict[str, list] = defaultdict(list)
    for r in results:
        out[r["config"]].append((r, r["attempts"][-1]))
        if r["config"] == "llm_kbs":
            out["llm_kbs@first"].append((r, r["attempts"][0]))
    return out


# ------------------------------------------------------------------ statistik

def mcnemar_exact(b: int, c: int) -> float:
    """p-value dua sisi McNemar exact; b, c = pasangan diskordan."""
    n = b + c
    if n == 0:
        return 1.0
    k = min(b, c)
    tail = sum(math.comb(n, i) for i in range(k + 1)) / 2 ** n
    return min(1.0, 2 * tail)


def hallucination_counts(rows: list[tuple[dict, dict]]) -> dict[str, tuple[int, int]]:
    """{case_id: (unsupported, verified+unsupported)} dijumlah atas semua run."""
    acc: dict[str, list[int]] = defaultdict(lambda: [0, 0])
    for r, a in rows:
        for v in a.get("verdicts", []):
            if is_ctjs(v) and v["status"] != "UNRESOLVED":
                acc[r["case_id"]][1] += 1
                acc[r["case_id"]][0] += v["status"] == "UNSUPPORTED"
    return {k: (u, n) for k, (u, n) in acc.items()}


def rate(counts: dict[str, tuple[int, int]], ids) -> float | None:
    u = sum(counts[i][0] for i in ids if i in counts)
    n = sum(counts[i][1] for i in ids if i in counts)
    return u / n if n else None


def bootstrap_ci(counts: dict[str, tuple[int, int]], case_ids: list[str], n_boot: int = N_BOOT,
                 seed: int = SEED) -> tuple[float, float] | None:
    if not case_ids:
        return None
    rng = random.Random(seed)
    vals = []
    for _ in range(n_boot):
        sample = [rng.choice(case_ids) for _ in case_ids]
        r = rate(counts, sample)
        if r is not None:
            vals.append(r)
    if not vals:
        return None
    vals.sort()
    lo = vals[int(0.025 * (len(vals) - 1))]
    hi = vals[int(math.ceil(0.975 * (len(vals) - 1)))]
    return lo, hi


# ------------------------------------------------------------------ metrik

def correct(case: dict, r: dict, a: dict, kb) -> bool:
    return bool(a.get("syntax_ok", True)) and task_correct(case, usages_of(a), kb)


def compute(results: list[dict], cases: dict[str, dict], kb=None) -> dict:
    m: dict = {"n_results": len(results), "configs": {}}
    case_ids = sorted({r["case_id"] for r in results})
    for name, rows in sorted(views(results).items()):
        d: dict = {"n_runs": len(rows)}
        counts = hallucination_counts(rows)
        d["hallucination_rate"] = rate(counts, case_ids)
        ci = bootstrap_ci(counts, case_ids)
        d["hallucination_rate_ci95"] = list(ci) if ci else None
        d["unsupported"] = sum(u for u, _ in counts.values())
        d["ctjs_decided"] = sum(n for _, n in counts.values())

        types = Counter(v.get("hallucination_type") for _, a in rows for v in a.get("verdicts", [])
                        if is_ctjs(v) and v["status"] == "UNSUPPORTED")
        tot = sum(types.values())
        d["composition"] = {t: {"count": types.get(t, 0), "share": types.get(t, 0) / tot if tot else None}
                            for t in ("outdated", "invented")}

        rule_counts = Counter(v["rule"] for _, a in rows for v in a.get("verdicts", [])
                              if v["status"] == "UNSUPPORTED")
        d["rule_violations_per_run"] = {k: rule_counts.get(k, 0) / len(rows) if rows else 0 for k in RULES}

        cov: dict = defaultdict(lambda: [0, 0])
        for r, a in rows:
            lvl = cases.get(r["case_id"], {}).get("level", "?")
            for v in a.get("verdicts", []):
                if is_ctjs(v):
                    cov[lvl][1] += 1
                    cov[lvl][0] += v["status"] != "UNRESOLVED"
        d["coverage_by_level"] = {str(k): (x / n if n else None) for k, (x, n) in sorted(cov.items(), key=str)}

        by_run: dict[int, dict[str, bool]] = defaultdict(dict)
        for r, a in rows:
            if r["case_id"] in cases:
                by_run[r["run"]][r["case_id"]] = correct(cases[r["case_id"]], r, a, kb)
        d["task_accuracy_by_run"] = {str(k): sum(v.values()) / len(v) for k, v in sorted(by_run.items()) if v}
        accs = list(d["task_accuracy_by_run"].values())
        d["task_accuracy_run1"] = d["task_accuracy_by_run"].get("1")
        d["task_accuracy_mean"] = sum(accs) / len(accs) if accs else None
        per_case: dict[str, set] = defaultdict(set)
        for run in by_run.values():
            for cid, ok in run.items():
                per_case[cid].add(ok)
        d["consistency"] = (sum(len(s) == 1 for s in per_case.values()) / len(per_case)) if per_case else None

        if not name.endswith("@first"):
            d["final_status"] = {s: sum(r["final_status"] == s for r, _ in rows) for s in STATUSES}
        if name == "llm_kbs":
            reps = [len(r["attempts"]) - 1 for r, _ in rows]
            failed_first = [r for r, _ in rows if r["attempts"][0].get("syntax_ok") is False or any(
                v["status"] == "UNSUPPORTED" for v in r["attempts"][0].get("verdicts", []))]
            fixed = [r for r in failed_first if r["final_status"] in ("SUCCESS", "UNRESOLVED_API")]
            d["repairs"] = {"mean": sum(reps) / len(reps) if reps else None, "max": max(reps, default=None),
                            "needed": len(failed_first),
                            "fixed_share": len(fixed) / len(failed_first) if failed_first else None}
        m["configs"][name] = d
        m["configs"][name]["_by_run1"] = by_run.get(1, {})

    m["mcnemar_run1"] = {}
    kbs = m["configs"].get("llm_kbs", {}).get("_by_run1", {})
    for base in ("llm_only", "llm_context"):
        other = m["configs"].get(base, {}).get("_by_run1", {})
        common = sorted(set(kbs) & set(other))
        b = sum(kbs[c] and not other[c] for c in common)
        c_ = sum(other[c] and not kbs[c] for c in common)
        m["mcnemar_run1"][f"llm_kbs_vs_{base}"] = {"n": len(common), "kbs_only_correct": b,
                                                     "base_only_correct": c_, "p_value": mcnemar_exact(b, c_)}
    for d in m["configs"].values():
        d.pop("_by_run1", None)
    return m


def verifier_gold(kb, neg_dir: Path) -> dict | None:
    """Presisi/recall verifier terhadap label T43 (data/negative/labels.jsonl). Positif = invalid."""
    lab = Path(neg_dir) / "labels.jsonl"
    if kb is None or not lab.exists():
        return None
    from kbs.extractor import extract

    gold = defaultdict(list)
    for ln in lab.read_text(encoding="utf-8").splitlines():
        if ln.strip():
            g = json.loads(ln)
            gold[g["case_id"]].append(g)
    tp = fp = fn = tn = unresolved_invalid = missing = 0
    for cid, labels in gold.items():
        code = (Path(neg_dir) / f"{cid}.js").read_text(encoding="utf-8")
        ex = extract(code, kb)
        kb.assert_custom_triggers(ex.custom_triggers)
        try:
            vs = {(u.line, u.kind, u.owner, u.member): v for u, v in zip(ex.usages, kb.check_all(ex.usages))}
        finally:
            kb.retract_custom_triggers()
        for g in labels:
            if g["label"] == "ignore":
                continue
            v = vs.get((g["line"], g["kind"], g["owner"], g["member"]))
            pred = v is not None and v.status.value == "UNSUPPORTED"
            if v is None:
                missing += 1
            if g["label"] == "invalid":
                tp += pred
                fn += not pred
                unresolved_invalid += v is not None and v.status.value == "UNRESOLVED"
            else:
                fp += pred
                tn += not pred
    return {"tp": tp, "fp": fp, "fn": fn, "tn": tn, "unresolved_on_invalid": unresolved_invalid,
            "labels_not_extracted": missing,
            "precision": tp / (tp + fp) if tp + fp else None, "recall": tp / (tp + fn) if tp + fn else None}


def reference_false_positives(kb, ref_dir: Path) -> dict | None:
    if kb is None or not Path(ref_dir).exists():
        return None
    from kbs.extractor import extract

    per = {}
    for f in sorted(Path(ref_dir).glob("*.js")):
        ex = extract(f.read_text(encoding="utf-8"), kb)
        kb.assert_custom_triggers(ex.custom_triggers)
        try:
            per[f.stem] = sum(v.status.value == "UNSUPPORTED" for v in kb.check_all(ex.usages))
        finally:
            kb.retract_custom_triggers()
    return {"total_unsupported": sum(per.values()), "files": len(per),
            "files_with_fp": sorted(k for k, n in per.items() if n)}


# ------------------------------------------------------------------ keluaran

def write_tables(m: dict, out_dir: Path) -> list[Path]:
    out_dir.mkdir(parents=True, exist_ok=True)
    paths = []
    cfgs = list(m["configs"])

    def w(name, header, rows):
        p = out_dir / name
        with p.open("w", newline="", encoding="utf-8") as f:
            cw = csv.writer(f)
            cw.writerow(header)
            cw.writerows(rows)
        paths.append(p)

    def fmt(x):
        return "" if x is None else (f"{x:.4f}" if isinstance(x, float) else x)

    w("summary.csv", ["config", "hallucination_rate", "ci95_low", "ci95_high", "task_accuracy_run1",
                      "task_accuracy_mean", "consistency", "outdated", "invented"],
      [[c, fmt(d["hallucination_rate"]), fmt((d["hallucination_rate_ci95"] or [None, None])[0]),
        fmt((d["hallucination_rate_ci95"] or [None, None])[1]), fmt(d["task_accuracy_run1"]),
        fmt(d["task_accuracy_mean"]), fmt(d["consistency"]), d["composition"]["outdated"]["count"],
        d["composition"]["invented"]["count"]] for c, d in m["configs"].items()])
    w("rule_violations.csv", ["config"] + RULES,
      [[c] + [fmt(float(d["rule_violations_per_run"][r])) for r in RULES] for c, d in m["configs"].items()])
    levels = sorted({lv for d in m["configs"].values() for lv in d["coverage_by_level"]})
    w("coverage_by_level.csv", ["config"] + [f"level_{lv}" for lv in levels],
      [[c] + [fmt(d["coverage_by_level"].get(lv)) for lv in levels] for c, d in m["configs"].items()])
    w("final_status.csv", ["config"] + STATUSES,
      [[c] + [d["final_status"][s] for s in STATUSES] for c, d in m["configs"].items() if "final_status" in d])
    w("mcnemar_run1.csv", ["comparison", "n", "kbs_only_correct", "base_only_correct", "p_value"],
      [[k, v["n"], v["kbs_only_correct"], v["base_only_correct"], fmt(v["p_value"])]
       for k, v in m["mcnemar_run1"].items()])
    _ = cfgs
    return paths


# Palet: skill dataviz (references/palette.md), mode terang.
SERIES = ["#257de0", "#f47230"]
STATUS_COLORS = {"SUCCESS": "#0aac23", "UNRESOLVED_API": "#fbb315", "MAX_REPAIRS_EXCEEDED": "#f18a59",
                 "VALIDATION_FAILED": "#dc3c3d"}
TEXT, TEXT2 = "#191919", "#666666"


def _style(ax):
    for s in ("top", "right"):
        ax.spines[s].set_visible(False)
    for s in ("left", "bottom"):
        ax.spines[s].set_color("#cccccc")
    ax.tick_params(colors=TEXT2, labelsize=9)
    ax.grid(axis="y", color="#eeeeee", linewidth=0.8)
    ax.set_axisbelow(True)


def write_figures(m: dict, out_dir: Path) -> list[Path]:
    import matplotlib

    matplotlib.use("Agg")
    import matplotlib.pyplot as plt

    out_dir.mkdir(parents=True, exist_ok=True)
    paths = []
    cfgs = [c for c in config.CONFIGS if c in m["configs"]]

    # 1. hallucination rate per konfigurasi: attempt akhir vs (llm_kbs) attempt pertama
    fig, ax = plt.subplots(figsize=(6.4, 3.8), dpi=150)
    _style(ax)
    width = 0.36
    series = [("final code", {c: m["configs"][c] for c in cfgs}),
              ("first attempt", {"llm_kbs": m["configs"].get("llm_kbs@first")})]
    for si, (label, data) in enumerate(series):
        xs, ys, errs = [], [], [[], []]
        for i, c in enumerate(cfgs):
            d = data.get(c)
            if not d or d["hallucination_rate"] is None:
                continue
            off = (si - 0.5) * width if c == "llm_kbs" else 0
            y = d["hallucination_rate"] * 100
            lo, hi = [v * 100 for v in (d["hallucination_rate_ci95"] or [y / 100, y / 100])]
            xs.append(i + off)
            ys.append(y)
            errs[0].append(y - lo)
            errs[1].append(hi - y)
        if not xs:
            continue
        ax.bar(xs, ys, width=width - 0.02, color=SERIES[si], label=label, edgecolor="white", linewidth=2)
        ax.errorbar(xs, ys, yerr=errs, fmt="none", ecolor=TEXT2, elinewidth=1, capsize=3)
        for x, y in zip(xs, ys):
            ax.text(x, y + 0.5, f"{y:.1f}%", ha="center", va="bottom", fontsize=8, color=TEXT)
    ax.set_xticks(range(len(cfgs)), cfgs)
    tops = [b.get_height() for b in ax.patches] or [0]
    ax.set_ylim(0, max(5.0, max(tops) * 1.25 + 2))
    ax.set_ylabel("Hallucination rate (%)", color=TEXT2, fontsize=9)
    ax.set_title("Hallucination rate per configuration (95% bootstrap CI)", color=TEXT, fontsize=10, loc="left")
    ax.legend(frameon=False, fontsize=8, labelcolor=TEXT)
    p = out_dir / "hallucination_rate.png"
    fig.savefig(p, facecolor="white", bbox_inches="tight", pad_inches=0.15)
    plt.close(fig)
    paths.append(p)

    # 2. distribusi final_status (batang bertumpuk horizontal, persen run)
    fig, ax = plt.subplots(figsize=(6.4, 2.8), dpi=150)
    _style(ax)
    ax.grid(axis="x", color="#eeeeee", linewidth=0.8)
    ax.grid(axis="y", visible=False)
    for i, c in enumerate(cfgs):
        fs = m["configs"][c]["final_status"]
        n = sum(fs.values()) or 1
        left = 0.0
        for s in STATUSES:
            w = fs[s] / n * 100
            if w:
                ax.barh(i, w, left=left, color=STATUS_COLORS[s], edgecolor="white", linewidth=2, height=0.6,
                        label=s if i == 0 or s not in ax.get_legend_handles_labels()[1] else None)
                if w >= 8:
                    ax.text(left + w / 2, i, f"{w:.0f}%", ha="center", va="center", fontsize=8, color=TEXT)
            left += w
    handles, labels = ax.get_legend_handles_labels()
    uniq = dict(zip(labels, handles))
    ax.legend([uniq[s] for s in STATUSES if s in uniq], [s for s in STATUSES if s in uniq], frameon=False,
              fontsize=7, ncol=4, loc="upper center", bbox_to_anchor=(0.5, -0.18), labelcolor=TEXT)
    ax.set_yticks(range(len(cfgs)), cfgs)
    ax.invert_yaxis()
    ax.set_xlim(0, 100)
    ax.set_xlabel("% of runs", color=TEXT2, fontsize=9)
    ax.set_title("Final status per configuration", color=TEXT, fontsize=10, loc="left")
    p = out_dir / "final_status.png"
    fig.savefig(p, facecolor="white", bbox_inches="tight", pad_inches=0.15)
    plt.close(fig)
    paths.append(p)
    return paths


def run(results_dir: Path, cases_dir: Path, out_dir: Path, kb=None, ref_dir: Path | None = None,
        neg_dir: Path | None = None, figures: bool = True) -> dict:
    results = load_results(results_dir)
    cases = load_cases(cases_dir)
    m = compute(results, cases, kb)
    m["verifier_gold_t43"] = verifier_gold(kb, neg_dir) if neg_dir else None
    m["reference_false_positives"] = reference_false_positives(kb, ref_dir) if ref_dir else None
    ann = ROOT / "data" / "annotations" / "sample.jsonl"
    m["verifier_gold_t52"] = None if not ann.exists() else "belum diimplementasikan: format T52 belum ditetapkan"
    out_dir.mkdir(parents=True, exist_ok=True)
    (out_dir / "metrics.json").write_text(json.dumps(m, ensure_ascii=False, indent=2), encoding="utf-8")
    write_tables(m, out_dir / "tables")
    if figures and results:
        write_figures(m, out_dir / "figures")
    return m


def main(argv=None) -> int:
    ap = argparse.ArgumentParser()
    ap.add_argument("--results", type=Path, default=config.RESULTS_DIR)
    ap.add_argument("--cases", type=Path, default=config.TEST_CASES_DIR)
    ap.add_argument("--out", type=Path, default=None, help="default: sama dengan --results")
    ap.add_argument("--no-kb", action="store_true")
    args = ap.parse_args(argv)
    kb = None
    if not args.no_kb:
        from kbs.kb import KnowledgeBase
        kb = KnowledgeBase()
    m = run(args.results, args.cases, args.out or args.results, kb=kb, ref_dir=ROOT / "data" / "reference",
            neg_dir=ROOT / "data" / "negative")
    print(json.dumps({c: {k: d[k] for k in ("hallucination_rate", "task_accuracy_run1")}
                      for c, d in m["configs"].items()}, indent=2))
    return 0


if __name__ == "__main__":
    sys.exit(main())
