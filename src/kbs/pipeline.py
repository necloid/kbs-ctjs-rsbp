"""Menjalankan satu kasus uji pada satu konfigurasi. Hasil ditulis sesuai docs/CONTRACTS.md."""

from __future__ import annotations

from . import config


def run_case(case: dict, config_name: str, run: int) -> dict:
    """
    llm_only    : prompt = tugas
    llm_context : prompt = tugas + KnowledgeBase.context_for(...)
    llm_kbs     : seperti llm_context, lalu loop:
                  extract_usages -> KnowledgeBase.check_all -> jika ada UNSUPPORTED,
                  kirim alasan + pengganti ke LLM, maks. config.MAX_REPAIRS kali
    Semua konfigurasi: `node --check` untuk sintaks, dan verdicts dicatat untuk evaluasi.
    """
    if config_name not in config.CONFIGS:
        raise ValueError(config_name)
    raise NotImplementedError
