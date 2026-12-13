"""Konfigurasi eksperimen. Nilai di sini harus sama untuk ketiga konfigurasi."""

from pathlib import Path

ROOT = Path(__file__).resolve().parents[2]

# Sumber pengetahuan
CTJS_REPO = "https://github.com/Synnerz/ctjs.git"
CTJS_COMMIT = "0bbc75e"  # dibekukan; "build: finish 26.2 port", 9 Agustus 2026
CTJS_DIR = ROOT / "vendor" / "ctjs"

KB_RULES = ROOT / "kb" / "rules.pl"

# LLM
LLM_PROVIDER = "nanogpt"
LLM_MODEL = "deepseek/deepseek-v4.1-flash-1017"
NANOGPT_BASE_URL = "https://nano-gpt.com/api/v1"
MAX_TOKENS = 4096
TEMPERATURE = 0.0
RUNS_PER_CASE = 3
MAX_REPAIRS = 2

CONFIGS = ("llm_only", "llm_context", "llm_kbs")

TEST_CASES_DIR = ROOT / "data" / "test_cases"
RESULTS_DIR = ROOT / "results"
