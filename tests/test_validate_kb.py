"""Test untuk scripts/validate_kb.py (T14)."""

import importlib.util
import sys

import pytest

from kbs.config import CTJS_DIR, ROOT

_spec = importlib.util.spec_from_file_location("validate_kb", ROOT / "scripts" / "validate_kb.py")
vk = importlib.util.module_from_spec(_spec)
sys.modules["validate_kb"] = vk
_spec.loader.exec_module(vk)


def test_parse_term_with_quotes_and_nested():
    t = vk.parse_fact("source(removed_method('ChatLib', getChatMessage, 'event.message'), 'docs/MIGRATION.md', 154).")
    assert t[0] == "source"
    assert t[1][0] == ("removed_method", ["ChatLib", "getChatMessage", "event.message"])
    assert t[1][1:] == ["docs/MIGRATION.md", "154"]
    assert vk.parse_fact("method('A.B', x, 0, inf).") == ("method", ["A.B", "x", "0", "inf"])


GOOD = """\
class('A').
source(class('A'), 'f.kt', 1).
method('A', m, 0, 1).
source(method('A', m, 0, 1), 'f.kt', 2).
extends('B', 'A').
source(extends('B', 'A'), 'f.kt', 3).
returns('A', m, 'B').
source(returns('A', m, 'B'), 'f.kt', 2).
trigger(t, 'B').
source(trigger(t, 'B'), 'f.kt', 3).
complete_owner('A').
source(complete_owner('A'), 'f.kt', 1).
"""


def run(tmp_path, text, lines=5):
    (tmp_path / "facts").mkdir()
    (tmp_path / "facts" / "k.pl").write_text(text, encoding="utf-8")
    (tmp_path / "f.kt").write_text("x\n" * lines, encoding="utf-8")
    return vk.validate(tmp_path / "facts", source_root=tmp_path)


def test_good_kb_has_no_violations(tmp_path):
    assert run(tmp_path, GOOD) == []


@pytest.mark.parametrize("extra, expected", [
    ("method('A', n, 0, 0).\n", "tanpa source"),
    ("source(method('A', zz, 0, 0), 'f.kt', 1).\n", "source tanpa fakta"),
    ("removed_class('A', none).\nsource(removed_class('A', none), 'f.kt', 1).\n", "removed_class"),
    ("extends('C', 'Nope').\nsource(extends('C', 'Nope'), 'f.kt', 1).\n", "extends"),
    ("trigger(u, 'Nope').\nsource(trigger(u, 'Nope'), 'f.kt', 1).\n", "trigger"),
    ("removed_trigger(t, none).\nsource(removed_trigger(t, none), 'f.kt', 1).\n", "removed_trigger"),
    ("removed_method('A', m, none).\nsource(removed_method('A', m, none), 'f.kt', 1).\n", "removed_method"),
    ("method('A', bad, 3, 1).\nsource(method('A', bad, 3, 1), 'f.kt', 1).\n", "Min > Max"),
    ("method('A', m, 0, 1).\nsource(method('A', m, 0, 1), 'f.kt', 2).\n", "ganda"),
    ("method('A', far, 0, 0).\nsource(method('A', far, 0, 0), 'f.kt', 99).\n", "baris"),
    ("method('A', gone, 0, 0).\nsource(method('A', gone, 0, 0), 'nofile.kt', 1).\n", "tidak ada"),
    ("returns('A', ghost, 'B').\nsource(returns('A', ghost, 'B'), 'f.kt', 1).\n", "returns"),
    ("complete_owner('Zed').\nsource(complete_owner('Zed'), 'f.kt', 1).\n", "complete_owner"),
    ("extends('D', 'E').\nsource(extends('D', 'E'), 'f.kt', 1).\nmethod('E', q, 0, 0).\n"
     "source(method('E', q, 0, 0), 'f.kt', 1).\ncomplete_owner('D').\nsource(complete_owner('D'), 'f.kt', 1).\n",
     "complete_owner"),  # parent E tidak complete
    ("callback_arg(t, 0, ctx, 'GuiGraphicsTypo').\n"
     "source(callback_arg(t, 0, ctx, 'GuiGraphicsTypo'), 'f.kt', 1).\n",
     "callback_arg tipe"),  # salah ketik tanpa external_type tetap gagal
    ("external_type('A').\nsource(external_type('A'), 'f.kt', 1).\n",
     "external_type"),  # tidak boleh bertabrakan dengan owner CTJS
])
def test_violations_detected(tmp_path, extra, expected):
    problems = run(tmp_path, GOOD + extra)
    assert any(expected in p for p in problems), problems


def test_external_type_allows_callback_arg(tmp_path):
    extra = (
        "external_type('ExtCtx').\nsource(external_type('ExtCtx'), 'f.kt', 1).\n"
        "callback_arg(t, 0, ctx, 'ExtCtx').\nsource(callback_arg(t, 0, ctx, 'ExtCtx'), 'f.kt', 2).\n"
    )
    assert run(tmp_path, GOOD + extra) == []


@pytest.mark.skipif(not (CTJS_DIR / "src").exists(), reason="vendor/ctjs belum di-fetch")
def test_real_kb_has_zero_violations():
    assert vk.validate(ROOT / "kb" / "facts", source_root=CTJS_DIR) == []
