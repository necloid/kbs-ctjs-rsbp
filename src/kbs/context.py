"""Pemilihan nama relevan untuk blok konteks (rencana proyek bagian 10.2), deterministik per kasus.

Nama relevan = token permintaan yang sama dengan nama kelas (class/1) atau trigger di KB, ditambah
SINONIM (kata Indonesia/Inggris umum -> nama KB). Permintaan ditulis tanpa nama API (8.2), jadi tanpa
sinonim hampir tidak ada yang cocok. Tabel ini subjektif: perlu di-review (docs/PROGRESS.md, T34) dan
dibekukan bersama prompt saat T50.

Hasil disimpan di data/context/<id>.txt agar llm_context dan llm_kbs menerima konteks identik.
"""

from __future__ import annotations

import re
from pathlib import Path

from . import config

CONTEXT_DIR = config.ROOT / "data" / "context"

SYNONYMS: dict[str, tuple[str, ...]] = {
    # chat & pesan
    "chat": ("ChatLib", "chat"), "pesan": ("ChatLib", "chat", "TextComponent"), "kirim": ("ChatLib",),
    "mengirim": ("ChatLib", "messagesent"),
    "warna": ("ChatLib",), "berwarna": ("ChatLib",), "aksi": ("ChatLib",), "actionbar": ("ChatLib", "actionbar"),
    "hotbar": ("ChatLib", "TextComponent", "actionbar"),
    # tampilan / render
    "layar": ("Renderer", "renderoverlay"), "tampilkan": ("Renderer", "renderoverlay"),
    "gambar": ("Renderer",), "menggambar": ("Renderer",), "render": ("Renderer", "Renderer3d"),
    "hud": ("Renderer", "renderoverlay"),
    "teks": ("Text", "Renderer", "TextComponent"), "tulisan": ("Text", "Renderer"),
    "kotak": ("Renderer",), "persegi": ("Renderer",), "dunia3d": ("Renderer3d",),
    # teks interaktif
    "klik": ("TextComponent",), "diklik": ("TextComponent",), "hover": ("TextComponent",),
    # pemain / entitas / item
    "pemain": ("Player",), "player": ("Player",), "nama": ("Player",), "posisi": ("Player",),
    "item": ("Player", "Item"), "barang": ("Player", "Item"), "dipegang": ("Player", "Item"),
    "inventori": ("Player", "Inventory"), "inventory": ("Player", "Inventory"),
    "entitas": ("World", "Entity"), "entity": ("World", "Entity"), "mob": ("World", "Entity"),
    "makhluk": ("Entity",), "mati": ("entitydeath",), "damage": ("entitydamage",),
    "nyawa": ("Player",), "darah": ("Player",),
    # dunia / blok
    "blok": ("World", "Block", "playerinteract"), "block": ("World", "Block", "playerinteract"),
    "memukul": ("playerinteract",), "pukul": ("playerinteract",), "menghancurkan": ("playerinteract",),
    "menyerang": ("playerinteract",),
    "dunia": ("World", "worldload"), "world": ("World",), "server": ("Server",),
    # waktu
    "tick": ("tick",), "detik": ("step",), "jeda": ("step",), "berkala": ("step",),
    # lain-lain
    "perintah": ("command",), "command": ("command",), "tombol": ("KeyBind",), "keybind": ("KeyBind",),
    "suara": ("Sound",), "sound": ("Sound",), "scoreboard": ("Scoreboard",), "tablist": ("TabList",),
    "file": ("FileLib",), "berkas": ("FileLib",), "gui": ("Gui", "guiopened"), "mouse": ("guimouseclick",),
}

PHRASE_SYNONYMS: dict[str, tuple[str, ...]] = {
    "dalam dunia": ("Renderer3d", "renderworld"),
}


def select_names(request: str, kb) -> list[str]:
    raw_tokens = re.findall(r"[a-z0-9]+", request.lower())
    tokens = set(raw_tokens)
    normalized = " ".join(raw_tokens)
    names: set[str] = set()
    owners = {c.lower(): c for c in kb.class_names()}
    triggers = set(kb.trigger_names())
    for tok in tokens:
        if tok in owners:
            names.add(owners[tok])
        if tok in triggers:
            names.add(tok)
        names.update(SYNONYMS.get(tok, ()))
    for phrase, mapped in PHRASE_SYNONYMS.items():
        if phrase in normalized:
            names.update(mapped)
    return sorted(names, key=str.lower)


def stale_cases(cases: list[dict], kb, context_dir: Path = CONTEXT_DIR) -> list[str]:
    """Id kasus yang konteks tersimpannya tidak lagi sama dengan yang dihasilkan KB + sinonim sekarang."""
    stale = []
    for case in cases:
        path = Path(context_dir) / f"{case['id']}.txt"
        if path.exists() and path.read_text(encoding="utf-8") != kb.context_for(select_names(case["request"], kb)):
            stale.append(case["id"])
    return stale


def context_for_case(case: dict, kb, context_dir: Path = CONTEXT_DIR) -> str:
    """Baca data/context/<id>.txt; jika belum ada, buat dari select_names + kb.context_for lalu simpan."""
    path = Path(context_dir) / f"{case['id']}.txt"
    if path.exists():
        return path.read_text(encoding="utf-8")
    text = kb.context_for(select_names(case["request"], kb))
    path.parent.mkdir(parents=True, exist_ok=True)
    path.write_text(text, encoding="utf-8", newline="\n")
    return text
