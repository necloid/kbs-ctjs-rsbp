"""Provenance hasil eksperimen: manifest, konteks basi, dan pemeriksaan ulang verdict."""

import json
import shutil

import pytest

from kbs import config, provenance
from kbs.context import context_for_case, stale_cases
from kbs.llm import MockBackend
from kbs.pipeline import run_case, save_result
from kbs.run import load_cases, main

pytestmark = pytest.mark.skipif(shutil.which("swipl") is None or shutil.which("node") is None,
                                reason="butuh swipl dan node")


@pytest.fixture(scope="module")
def kb():
    from kbs.kb import KnowledgeBase

    return KnowledgeBase()


def args(out, *extra):
    return ["--config", "llm_only", "--ids", "event-02", "--runs", "1", "--out", str(out), *extra]


def test_run_records_what_produced_the_results(tmp_path):
    main(args(tmp_path))
    fp = json.loads((tmp_path / "manifest.json").read_text(encoding="utf-8"))["fingerprint"]
    assert fp["ctjs_commit"] == config.CTJS_COMMIT and fp["backend"] == "mock"
    assert all(len(fp[k]) == 64 for k in ("kb_sha256", "code_sha256", "prompts_sha256", "cases_sha256"))


def test_manifest_never_contains_api_key(tmp_path, monkeypatch):
    monkeypatch.setenv("LLM_API_KEY", "sk-secret-123")
    main(args(tmp_path))
    assert "sk-secret-123" not in (tmp_path / "manifest.json").read_text(encoding="utf-8")


def test_refuses_to_mix_setups_in_one_folder(tmp_path, monkeypatch):
    main(args(tmp_path))
    monkeypatch.setattr(config, "TEMPERATURE", 0.7)
    with pytest.raises(SystemExit, match="temperature"):
        main(args(tmp_path, "--force"))


def test_refuses_to_resume_results_without_manifest(tmp_path):
    main(args(tmp_path))
    (tmp_path / "manifest.json").unlink()
    with pytest.raises(SystemExit, match="manifest"):
        main(args(tmp_path, "--force"))


def test_stale_context_is_detected(tmp_path, kb):
    cases = load_cases(config.TEST_CASES_DIR, ["event-02"])
    context_for_case(cases[0], kb, tmp_path)
    assert stale_cases(cases, kb, tmp_path) == []
    (tmp_path / "event-02.txt").write_text("lama\n", encoding="utf-8")
    assert stale_cases(cases, kb, tmp_path) == ["event-02"]


def test_replay_detects_edited_verdicts(tmp_path, kb):
    case = load_cases(config.TEST_CASES_DIR, ["event-02"])[0]
    reply = '```js\nregister("chat", (event) => ChatLib.nope());\n```'
    path = save_result(run_case(case, "llm_only", 1, MockBackend(reply), kb), tmp_path)
    assert provenance.replay(tmp_path, kb) == (1, [])
    data = json.loads(path.read_text(encoding="utf-8"))
    for v in data["attempts"][0]["verdicts"]:
        v["status"] = "VERIFIED"
    path.write_text(json.dumps(data), encoding="utf-8")
    count, problems = provenance.replay(tmp_path, kb)
    assert count == 1 and len(problems) == 1 and "event-02" in problems[0]
