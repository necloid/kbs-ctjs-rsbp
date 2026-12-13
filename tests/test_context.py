"""Test pemilihan nama konteks dan tabel SYNONYMS terhadap 32 kasus uji."""

import json
import shutil

import pytest

from kbs import config
from kbs.context import select_names, stale_cases

pytestmark = pytest.mark.skipif(shutil.which("swipl") is None, reason="butuh swipl")


@pytest.fixture(scope="module")
def kb():
    from kbs.kb import KnowledgeBase

    return KnowledgeBase()


def test_synonyms_cover_critical_mappings(kb):
    assert "worldload" in select_names("Saat saya masuk ke sebuah dunia", kb)
    assert {"ChatLib", "TextComponent", "actionbar"} <= set(
        select_names("tampilkan tulisan di atas hotbar", kb)
    )
    assert "messagesent" in select_names("Setiap kali saya mengirim pesan di chat", kb)
    assert {"Entity", "entitydeath"} <= set(select_names("jika ada makhluk yang mati", kb))
    assert {"Entity", "entitydamage"} <= set(select_names("saat makhluk terkena damage", kb))
    assert {"Renderer3d", "renderworld"} <= set(select_names("Gambar garis di dalam dunia", kb))
    assert "playerinteract" in select_names("menyerang makhluk atau pemain lain", kb)
    assert "guimouseclick" in select_names("melepas tombol mouse saat GUI terbuka", kb)
    assert "Renderer3d" not in select_names("menampilkan garis pemisah di chat", kb)


def test_all_32_cases_cover_required_apis(kb):
    cases = [
        json.loads(ln)
        for f in sorted(config.TEST_CASES_DIR.glob("*.jsonl"))
        for ln in f.read_text(encoding="utf-8").splitlines()
        if ln.strip()
    ]
    assert len(cases) == 32
    for case in cases:
        names = {n.lower() for n in select_names(case["request"], kb)}
        for alt in case["required_apis"]:
            covered = False
            for opt in alt.split("|"):
                if opt.startswith("register:"):
                    covered |= opt.split(":", 1)[1].lower() in names
                elif "." in opt:
                    owner = opt.split(".", 1)[0].lower()
                    covered |= owner in names or owner.endswith("trigger")
                else:
                    covered |= opt.lower() in names or opt in ("cancel", "setTimeout")
            assert covered, f"{case['id']}: {alt} tidak tercakup oleh {sorted(names)}"


def test_saved_pilot_context_not_stale(kb):
    cases = [
        json.loads(ln)
        for f in sorted(config.TEST_CASES_DIR.glob("*.jsonl"))
        for ln in f.read_text(encoding="utf-8").splitlines()
        if ln.strip()
    ]
    assert stale_cases(cases, kb) == []
