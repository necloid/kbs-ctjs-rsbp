"""Format putusan rule engine. Kontrak antar-modul; lihat docs/CONTRACTS.md bagian 2."""

from __future__ import annotations

from dataclasses import asdict, dataclass, field
from enum import Enum
from typing import Literal


class Status(str, Enum):
    VERIFIED = "VERIFIED"
    UNSUPPORTED = "UNSUPPORTED"
    UNRESOLVED = "UNRESOLVED"


UsageKind = Literal["call", "trigger", "class_ref", "chain", "java_access"]


@dataclass(frozen=True)
class ApiUsage:
    """Satu pemakaian API yang ditemukan extractor di kode JS."""

    kind: UsageKind
    owner: str | None = None   # kelas/objek pemilik, mis. "ChatLib"; trigger: None
    member: str | None = None  # metode atau nama trigger/modifier
    arg_count: int | None = None
    line: int | None = None


@dataclass(frozen=True)
class Evidence:
    fact: str
    file: str
    line: int


@dataclass(frozen=True)
class Verdict:
    usage: ApiUsage
    status: Status
    reason: str
    rule: str
    replacement: str | None = None
    evidence: tuple[Evidence, ...] = field(default_factory=tuple)

    def __post_init__(self) -> None:
        if self.status is not Status.UNRESOLVED and not self.evidence:
            raise ValueError(f"{self.status.value} verdict requires evidence")

    def to_dict(self) -> dict:
        data = asdict(self)
        data["status"] = self.status.value
        return data
