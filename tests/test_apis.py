"""Test notasi API kasus uji (kbs.apis) dan validitas data kasus (T41)."""

import shutil
import sys
from pathlib import Path

import pytest

from kbs.apis import api_used, parse_api, task_correct
from kbs.verdict import ApiUsage as U


class FakeKB:
    def ancestors(self, owner):
        return {"PlayerMP": ["PlayerMP", "LivingEntity", "Entity"]}.get(owner, [owner])

    def trigger_class_of(self, t):
        return {"chat": "ChatTrigger", "command": "CommandTrigger"}.get(t)


def test_parse():
    s = parse_api("ChatLib.chat|TextComponent.chat")
    assert [(x.kind, x.owner, x.member) for x in s] == [("method", "ChatLib", "chat"),
                                                          ("method", "TextComponent", "chat")]
    assert parse_api("register:playerInteract")[0].member == "playerinteract"
    assert parse_api("Settings.SkinWrapper.isCapeEnabled")[0].owner == "Settings.SkinWrapper"
    assert parse_api("cancel")[0].kind == "name"


def test_matching():
    us = [U("trigger", member="chat", line=1), U("chain", "chat", "setCriteria", line=3),
          U("call", "PlayerMP", "getPos", 0, 2), U("class_ref", member="Message", line=4)]
    kb = FakeKB()
    assert api_used("register:Chat", us)
    assert api_used("ChatTrigger.setCriteria", us, kb)
    assert not api_used("ChatTrigger.setCriteria", us)  # tanpa KB kelas trigger tidak diketahui
    assert api_used("Entity.getPos", us, kb) and not api_used("Entity.getPos", us)
    assert api_used("Message", us) and not api_used("TextComponent", us)
    assert api_used("Foo.bar|register:chat", us)
    assert not api_used("CommandTrigger.setCriteria", us, kb)


def test_task_correct():
    case = {"required_apis": ["register:chat", "ChatLib.chat"], "forbidden_apis": ["ChatLib.getChatMessage"]}
    ok = [U("trigger", member="chat"), U("call", "ChatLib", "chat", 1)]
    assert task_correct(case, ok)
    assert not task_correct(case, ok[:1])
    assert not task_correct(case, ok + [U("call", "ChatLib", "getChatMessage", 1)])


@pytest.mark.skipif(shutil.which("swipl") is None or shutil.which("node") is None, reason="butuh swipl dan node")
def test_real_cases_and_references_pass():
    sys.path.insert(0, str(Path(__file__).resolve().parents[1] / "scripts"))
    import check_cases

    errors, _ = check_cases.check()
    assert errors == []
    assert sum(len(c) for c in check_cases.load().values()) >= 12
