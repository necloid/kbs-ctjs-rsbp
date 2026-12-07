"""Menjalankan satu kasus uji pada satu konfigurasi (T34). Hasil ditulis sesuai docs/CONTRACTS.md.

llm_only    : prompt = tugas
llm_context : prompt = tugas + konteks KB (data/context/<id>.txt, identik dengan llm_kbs)
llm_kbs     : seperti llm_context, lalu loop: extract -> KnowledgeBase.check_all -> jika ada UNSUPPORTED
              atau sintaks gagal, kirim daftar masalah (prompts/repair.txt) ke LLM, maks. config.MAX_REPAIRS kali
Semua konfigurasi: `node --check` untuk sintaks, dan verdict dicatat untuk evaluasi. Pada llm_only dan
llm_context, verdict hanya untuk penilaian dan tidak dikirim ke LLM.

final_status:
  SUCCESS              sintaks OK, tidak ada UNSUPPORTED, tidak ada UNRESOLVED pada simbol CTJS
  UNRESOLVED_API       sintaks OK, tidak ada UNSUPPORTED, ada UNRESOLVED pada simbol CTJS
                       (reason owner_incomplete / no_rule_applies; bukan java_access, owner '?', global non-CTJS)
  VALIDATION_FAILED    ada UNSUPPORTED atau sintaks gagal (llm_only, llm_context)
  MAX_REPAIRS_EXCEEDED llm_kbs masih gagal setelah MAX_REPAIRS perbaikan
"""

from __future__ import annotations

import json
import shutil
import subprocess
import tempfile
from pathlib import Path

from . import config
from .context import CONTEXT_DIR, context_for_case
from .extractor import extract
from .llm import LLMBackend, extract_code
from .verdict import Status, Verdict

PROMPTS_DIR = config.ROOT / "prompts"
CTJS_UNRESOLVED_REASONS = {"owner_incomplete", "no_rule_applies"}


def load_prompt(name: str, prompts_dir: Path = PROMPTS_DIR) -> str:
    return (Path(prompts_dir) / f"{name}.txt").read_text(encoding="utf-8")


def node_check(code: str) -> tuple[bool, str]:
    """`node --check` pada kode (tidak pernah menjalankan kode). Kembalikan (ok, pesan error)."""
    node = shutil.which("node")
    if node is None:
        raise RuntimeError("node tidak ditemukan di PATH")
    with tempfile.TemporaryDirectory() as d:
        path = Path(d) / "index.js"
        path.write_text(code, encoding="utf-8")
        out = subprocess.run([node, "--check", str(path)], capture_output=True, text=True, timeout=30)
    if out.returncode == 0:
        return True, ""
    lines = [ln for ln in out.stderr.splitlines() if ln.strip()]
    # baris berguna: "<path>:<n>" lalu potongan kode, lalu "SyntaxError: ..."
    err = next((ln for ln in lines if "Error" in ln), lines[-1] if lines else "syntax error")
    loc = next((ln for ln in lines if ln.startswith(str(path))), "")
    line_no = loc.rsplit(":", 1)[-1] if loc else "?"
    return False, f"line {line_no}: {err.strip()}"


def _src(e) -> str:
    """Sumber ringkas untuk prompt perbaikan: docs/... utuh, file Kotlin/JS cukup nama file."""
    f = e.file if e.file.startswith("docs/") else e.file.rsplit("/", 1)[-1]
    return f"{f}:{e.line}"


def _symbol(v: Verdict) -> str:
    u = v.usage
    if u.kind == "call":
        return f"{u.owner}.{u.member}"
    if u.kind == "chain":
        return f'register("{u.owner}").{u.member}'
    if u.kind == "trigger":
        return f'trigger "{u.member}"'
    return str(u.member)


def format_issue(v: Verdict) -> str:
    """Satu baris masalah untuk prompt perbaikan (format rencana proyek bagian 10.3)."""
    sym = _symbol(v)
    src = _src(v.evidence[0]) if v.evidence else "KB"
    where = f"line {v.usage.line}" if v.usage.line else "line ?"
    if v.rule == "R2":
        use = f"Use: {v.replacement}" if v.replacement else "It has no replacement; remove it or use another API."
        return f"- {where}: {sym} is removed (rule R2, {src}). {use}"
    if v.rule == "R3":
        rng = v.reason.removeprefix("arg_count(").removesuffix(")").replace("-inf", "+").replace("-", "–")
        return f"- {where}: {sym} expects {rng} arguments, got {v.usage.arg_count} (rule R3, {src})"
    if v.rule == "R4":
        return f"- {where}: {sym} does not exist (rule R4, {src}). Use a built-in trigger or createCustomTrigger."
    if v.rule == "R5":
        return f"- {where}: {v.usage.member} is not a modifier of trigger \"{v.usage.owner}\" (rule R5, {src})"
    if v.rule == "R6":
        return f"- {where}: {sym} does not exist (rule R6, {src})"
    if v.rule == "R7":
        return f"- {where}: {sym} is not a ChatTriggers global (rule R7, {src})"
    return f"- {where}: {sym} is invalid (rule {v.rule}, {src})"


def evaluate_code(code: str, kb) -> dict:
    """Sintaks + verdict untuk satu kode. Custom trigger di kode di-assert selama pemeriksaan."""
    syntax_ok, syntax_error = node_check(code)
    ex = extract(code, kb)
    kb.assert_custom_triggers(ex.custom_triggers)
    try:
        verdicts = kb.check_all(ex.usages)
        htypes = [kb.hallucination_type(v.usage) if v.status is Status.UNSUPPORTED else None for v in verdicts]
    finally:
        kb.retract_custom_triggers()
    return {"code": code, "syntax_ok": syntax_ok, "syntax_error": syntax_error,
            "custom_triggers": ex.custom_triggers, "verdict_objs": verdicts, "htypes": htypes}


def _attempt_record(ev: dict, response: str) -> dict:
    vs = []
    for v, h in zip(ev["verdict_objs"], ev["htypes"]):
        d = v.to_dict()
        d["hallucination_type"] = h
        vs.append(d)
    return {"response": response, "code": ev["code"], "syntax_ok": ev["syntax_ok"],
            "syntax_error": ev["syntax_error"], "custom_triggers": ev["custom_triggers"], "verdicts": vs}


def _status(ev: dict) -> str:
    vs = ev["verdict_objs"]
    if not ev["syntax_ok"] or any(v.status is Status.UNSUPPORTED for v in vs):
        return "FAILED"
    if any(v.status is Status.UNRESOLVED and v.reason in CTJS_UNRESOLVED_REASONS for v in vs):
        return "UNRESOLVED_API"
    return "SUCCESS"


def build_user_prompt(case: dict, config_name: str, kb, context_dir: Path = CONTEXT_DIR,
                      prompts_dir: Path = PROMPTS_DIR) -> str:
    if config_name == "llm_only":
        return load_prompt("task", prompts_dir).format(request=case["request"]).rstrip("\n")
    context = context_for_case(case, kb, context_dir)
    return load_prompt("context_header", prompts_dir).format(request=case["request"], context=context).rstrip("\n")


def run_case(case: dict, config_name: str, run: int, backend: LLMBackend, kb, *,
             context_dir: Path = CONTEXT_DIR, prompts_dir: Path = PROMPTS_DIR,
             max_repairs: int = config.MAX_REPAIRS) -> dict:
    if config_name not in config.CONFIGS:
        raise ValueError(config_name)
    system = load_prompt("system", prompts_dir).rstrip("\n")
    user = build_user_prompt(case, config_name, kb, context_dir, prompts_dir)
    tag = f"{case['id']}/{config_name}/run{run}"
    attempts = []
    response = backend.complete(system, user, config.TEMPERATURE, tag=f"{tag}/attempt0")
    ev = evaluate_code(extract_code(response), kb)
    attempts.append(_attempt_record(ev, response))
    status = _status(ev)

    if config_name == "llm_kbs":
        repairs = 0
        while status == "FAILED" and repairs < max_repairs:
            issues = [format_issue(v) for v in ev["verdict_objs"] if v.status is Status.UNSUPPORTED]
            if not ev["syntax_ok"]:
                issues.insert(0, f"- syntax error ({ev['syntax_error']})")
            repair = load_prompt("repair", prompts_dir).format(issues="\n".join(issues)).rstrip("\n")
            # prompt perbaikan memuat permintaan awal + kode terakhir + daftar masalah (satu giliran, deterministik)
            conversation = f"{user}\n\nYour previous code:\n```js\n{ev['code']}\n```\n\n{repair}"
            repairs += 1
            response = backend.complete(system, conversation, config.TEMPERATURE, tag=f"{tag}/attempt{repairs}")
            ev = evaluate_code(extract_code(response), kb)
            attempts.append(_attempt_record(ev, response))
            attempts[-1]["repair_prompt"] = repair
            status = _status(ev)
        final_status = "MAX_REPAIRS_EXCEEDED" if status == "FAILED" else status
    else:
        final_status = "VALIDATION_FAILED" if status == "FAILED" else status

    return {
        "case_id": case["id"],
        "config": config_name,
        "run": run,
        "model": getattr(backend, "model", backend.name),
        "backend": backend.name,
        "temperature": config.TEMPERATURE,
        "attempts": attempts,
        "final_code": ev["code"],
        "final_status": final_status,
    }


def result_path(results_dir: Path, case_id: str, config_name: str, run: int) -> Path:
    return Path(results_dir) / config_name / f"{case_id}_{run}.json"


def save_result(result: dict, results_dir: Path = config.RESULTS_DIR) -> Path:
    path = result_path(results_dir, result["case_id"], result["config"], result["run"])
    path.parent.mkdir(parents=True, exist_ok=True)
    path.write_text(json.dumps(result, ensure_ascii=False, indent=2), encoding="utf-8")
    return path
