"""Antarmuka backend LLM. Pipeline hanya bergantung pada `LLMBackend`, bukan SDK tertentu."""

from __future__ import annotations

from typing import Protocol


class LLMBackend(Protocol):
    def complete(self, system: str, user: str, temperature: float) -> str: ...


class MockBackend:
    """Untuk test: mengembalikan kode tetap."""

    def __init__(self, reply: str = 'register("chat", (event) => ChatLib.chat("hi"));') -> None:
        self.reply = reply

    def complete(self, system: str, user: str, temperature: float) -> str:
        return self.reply


# TODO: DeepSeekBackend (API kompatibel OpenAI), API key dari environment variable
