"""Test untuk scripts/build_migration.py (T13)."""

import importlib.util
import re
import sys

import pytest

from kbs.config import CTJS_DIR, ROOT

_spec = importlib.util.spec_from_file_location("build_migration", ROOT / "scripts" / "build_migration.py")
bm = importlib.util.module_from_spec(_spec)
sys.modules["build_migration"] = bm
_spec.loader.exec_module(bm)

pytestmark = pytest.mark.skipif(not (CTJS_DIR / "docs" / "MIGRATION.md").exists(),
                                reason="vendor/ctjs belum di-fetch")


def test_bullet_lines_detected():
    lines = bm.bullet_lines()
    assert 60 in lines and 72 in lines and 216 in lines
    assert 52 not in lines and 220 not in lines  # paragraf pembuka dan Misc Changes di luar cakupan


def test_every_bullet_is_fact_or_skipped():
    covered = {e.line for e in bm.ENTRIES} | {s.line for s in bm.SKIPPED}
    assert set(bm.bullet_lines()) - covered == set()
    assert covered - set(bm.bullet_lines()) == set()
    assert not ({e.line for e in bm.ENTRIES} & {s.line for s in bm.SKIPPED} - bm.PARTIAL_LINES)


def test_needles_and_consistency():
    assert bm.check() == []


def test_project_md_examples():
    pl = bm.render_facts()
    for fact, line in [
        ("removed_class('Tessellator', 'Renderer3d')", 179),
        ("removed_trigger(blockbreak, playerinteract)", 74),
        ("removed_method('ChatLib', getChatMessage, 'event.message')", 154),
    ]:
        assert f"\n{fact}.\nsource({fact}, 'docs/MIGRATION.md', {line}).\n" in pl, fact


def test_trigger_names_lowercase():
    for e in bm.ENTRIES:
        if e.kind == "removed_trigger":
            assert e.args[0] == e.args[0].lower()
            assert e.args[1] == e.args[1].lower()


def test_generated_files_up_to_date():
    assert (ROOT / "kb" / "facts" / "migration.pl").read_text(encoding="utf-8") == bm.render_facts()
    assert (ROOT / "kb" / "migration_skipped.md").read_text(encoding="utf-8") == bm.render_skipped()


def test_facts_load_in_prolog_style():
    for ln in bm.render_facts().splitlines():
        if ln and not ln.startswith("%"):
            assert re.fullmatch(r"(removed_\w+|source)\(.*\)\.", ln), ln
