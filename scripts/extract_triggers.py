#!/usr/bin/env python3
"""T12: ekstrak trigger bawaan dan argumen callback ke kb/facts/triggers.pl.

trigger/2      : diparse dari engine/Register.kt. Setiap `fun registerXxx(method: Any)` menjadi
                 trigger(xxx, KelasTrigger); kelas diambil dari baris `return KelasTrigger(...)`.
                 Alias (`= registerYyy(method)`) memakai kelas milik Yyy, sumber = baris alias.
callback_arg/4 : TABEL KURASI di bawah (CALLBACK_ARGS). KDoc "Passes through ..." di Register.kt
                 tidak lengkap dan tidak selalu sama dengan kode (mis. GUI_RENDER mengirim ctx
                 sebagai argumen pertama), jadi sumber kebenarannya adalah pemanggil
                 `TriggerType.X.triggerAll(...)`. Hanya argumen yang tipe CTJS-nya terlihat pasti
                 di kode yang ditulis; sisanya tidak ditulis (extractor memberi owner `?`).
                 Setiap entri diperiksa: `needle` harus ada di baris yang dikutip.
Modifier       : `[Kelas.metode]` di bagian "Available modifications" KDoc diperiksa ada sebagai
                 `fun metode` di api/triggers/Kelas.kt (check_modifiers). Faktanya sendiri
                 (method/4, extends/2) menjadi tugas T11.

Pemakaian: python scripts/extract_triggers.py [--check]
"""

from __future__ import annotations

import argparse
import re
import sys
from dataclasses import dataclass
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(ROOT / "src"))
from kbs.config import CTJS_DIR  # noqa: E402

KT = "src/main/kotlin/com/chattriggers/ctjs/"
JV = "src/main/java/com/chattriggers/ctjs/internal/mixins/"
REGISTER_PATH = KT + "engine/Register.kt"
TRIGGERS_DIR = KT + "api/triggers/"
OUT_PATH = ROOT / "kb" / "facts" / "triggers.pl"

REGISTER_FUN = re.compile(r"^\s*fun register([A-Z]\w*)\(method: Any\)(.*)$")
ALIAS_BODY = re.compile(r"=\s*register([A-Z]\w*)\(method\)")
RETURN_CLS = re.compile(r"return\s+(\w+Trigger)\(")
MODIFIER_REF = re.compile(r"\[(\w+)\.(\w+)\]")


@dataclass(frozen=True)
class Trigger:
    name: str  # huruf kecil, sama dengan kunci methodMap di Register.kt
    cls: str
    line: int


@dataclass(frozen=True)
class CallbackArg:
    trigger: str
    index: int | str  # 0-based, atau `last` untuk argumen terakhir (jumlah argumen variabel)
    name: str  # nama deskriptif untuk pembaca; tidak dipakai aturan
    type: str
    file: str
    line: int
    needle: str  # kutipan yang harus ada di baris tersebut


def parse_triggers(text: str) -> list[Trigger]:
    lines = text.splitlines()
    direct: dict[str, Trigger] = {}
    aliases: dict[str, tuple[str, int]] = {}
    for i, line in enumerate(lines):
        m = REGISTER_FUN.match(line)
        if not m:
            continue
        name = m.group(1).lower()
        if alias := ALIAS_BODY.search(m.group(2)):
            aliases[name] = (alias.group(1).lower(), i + 1)
            continue
        for j in range(i + 1, min(i + 4, len(lines))):
            if r := RETURN_CLS.search(lines[j]):
                direct[name] = Trigger(name, r.group(1), j + 1)
                break
        else:
            raise ValueError(f"kelas trigger untuk register{m.group(1)} tidak ditemukan (baris {i + 1})")
    result = list(direct.values())
    for name, (target, line) in aliases.items():
        result.append(Trigger(name, direct[target].cls, line))
    return sorted(result, key=lambda t: t.line)


def parse_modifiers(text: str) -> dict[str, list[tuple[str, str]]]:
    """trigger -> daftar (Kelas, metode) dari bagian 'Available modifications' KDoc-nya."""
    lines = text.splitlines()
    out: dict[str, list[tuple[str, str]]] = {}
    doc: list[str] = []
    doc_end = -10
    in_doc = False
    for i, line in enumerate(lines):
        s = line.strip()
        if s.startswith("/**"):
            in_doc, doc = True, []
        if in_doc:
            doc.append(s)
            if s.endswith("*/"):
                in_doc, doc_end = False, i
            continue
        m = REGISTER_FUN.match(line)
        if m and i - doc_end <= 3:
            body = "\n".join(doc)
            if "Available modifications" in body:
                section = body.split("Available modifications", 1)[1]
                out[m.group(1).lower()] = MODIFIER_REF.findall(section)
    return out


def check_modifiers() -> list[str]:
    """Kembalikan daftar masalah: modifier di KDoc yang tidak ada sebagai `fun` di kelas trigger-nya."""
    problems = []
    mods = parse_modifiers((CTJS_DIR / REGISTER_PATH).read_text(encoding="utf-8"))
    for trig, refs in mods.items():
        for cls, member in refs:
            f = CTJS_DIR / (TRIGGERS_DIR + cls + ".kt")
            if not f.exists():
                problems.append(f"{trig}: {cls}.kt tidak ada")
            elif not re.search(rf"\bfun\s+(?:<[^>]*>\s*)?{member}\b", f.read_text(encoding="utf-8")):
                problems.append(f"{trig}: {cls}.{member} tidak ditemukan")
    return problems


CL = KT + "internal/listeners/ClientListener.kt"
CT_EVENTS = KT + "internal/engine/CTEvents.kt"
# Tipe non-CTJS (Minecraft) yang diteruskan ke callback; ditandai external_type/1 agar validate_kb
# tetap menolak salah ketik sambil menjaga kelas non-CTJS terpisah dari class/1.
EXTERNAL_TYPES: tuple[tuple[str, str, int, str], ...] = (
    ("GuiGraphicsExtractor", CT_EVENTS, 39, "fun render(context: GuiGraphicsExtractor"),
)
# Argumen callback yang tipe CTJS-nya pasti, plus `ctx` (GuiGraphicsExtractor) pada trigger render.
# Dikecualikan dengan sengaja (lihat kb/README.md):
#   playerinteract[1] (union Block/Entity/Item), dropitem[2] (CancellableEvent atau CallbackInfo),
#   entitydeath[0] (`this` milik mixin, bukan pembungkus CTJS), semua `ci`/`cir` (Mixin),
#   dan argumen primitif/Minecraft lain (screen, packet, mouseX, ...).
CALLBACK_ARGS: tuple[CallbackArg, ...] = (
    CallbackArg("chat", "last", "event", "ChatTrigger.Event", CL, 229, "ChatTrigger.Event("),
    CallbackArg("actionbar", "last", "event", "ChatTrigger.Event", CL, 229, "ChatTrigger.Event("),
    CallbackArg("messagesent", 1, "event", "CancellableEvent", CL, 75, "CancellableEvent()"),
    CallbackArg("guirender", 0, "ctx", "GuiGraphicsExtractor", CL, 92, "TriggerType.GUI_RENDER.triggerAll(ctx"),
    CallbackArg("postguirender", 0, "ctx", "GuiGraphicsExtractor", CL, 99,
                "TriggerType.POST_GUI_RENDER.triggerAll(ctx"),
    CallbackArg("guikey", 3, "event", "CancellableEvent", CL, 104, "CancellableEvent()"),
    CallbackArg("guimouseclick", 5, "event", "CancellableEvent", KT + "internal/listeners/MouseListener.kt", 54,
                "CancellableEvent()"),
    CallbackArg("renderoverlay", 0, "ctx", "GuiGraphicsExtractor", CL, 128,
                "TriggerType.RENDER_OVERLAY.triggerAll(ctx)"),
    CallbackArg("playerinteract", 0, "interaction", "PlayerInteraction", CL, 149, "PlayerInteraction.AttackBlock"),
    CallbackArg("playerinteract", 2, "event", "CancellableEvent", CL, 146, "CancellableEvent()"),
    CallbackArg("renderentity", 0, "entity", "Entity", CL, 134, "Entity.fromMC(entity)"),
    CallbackArg("renderblockentity", 0, "blockEntity", "BlockEntity", CL, 140, "BlockEntity(blockEntity)"),
    CallbackArg("drawblockhighlight", 0, "pos", "BlockPos", KT + "internal/listeners/WorldListener.kt", 16,
                "BlockPos(bp)"),
    CallbackArg("drawblockhighlight", 1, "event", "CancellableEvent", KT + "internal/listeners/WorldListener.kt", 15,
                "CancellableEvent()"),
    CallbackArg("entitydamage", 0, "entity", "Entity", JV + "PlayerMixin.java", 45, "Entity.fromMC(target)"),
    CallbackArg("dropitem", 0, "item", "Item", JV + "AbstractContainerScreenMixin.java", 62,
                "Item.fromMC(menu.getCarried())"),
    CallbackArg("itemtooltip", 1, "item", "Item", JV + "AbstractContainerScreenMixin.java", 51, "Item.fromMC(stack)"),
    CallbackArg("spawnparticle", 0, "particle", "Particle", JV + "ParticleEngineMixin.java", 15,
                "new com.chattriggers.ctjs.api.entity.Particle(particle)"),
    CallbackArg("soundplay", 0, "position", "Vec3f", JV + "sound/SoundEngineMixin.java", 30, "new Vec3f("),
)


def atom(s: str) -> str:
    return s if re.fullmatch(r"[a-z]\w*", s) else f"'{s}'"


def generate() -> str:
    triggers = parse_triggers((CTJS_DIR / REGISTER_PATH).read_text(encoding="utf-8"))
    known = {t.name for t in triggers}
    out = [
        "% GENERATED oleh scripts/extract_triggers.py (T12). Jangan diedit manual.",
        f"% trigger/2: dari {REGISTER_PATH} (nama = nama fungsi registerXxx dalam huruf kecil).",
        "% callback_arg/4: indeks 0-based, atau `last`; hanya argumen bertipe CTJS yang pasti (lihat kb/README.md).",
        "",
        "% --- trigger/2 ---",
    ]
    for t in triggers:
        fact = f"trigger({t.name}, '{t.cls}')"
        out += [f"{fact}.", f"source({fact}, '{REGISTER_PATH}', {t.line})."]
    out += ["", "% --- external_type/1 ---"]
    for name, file, line, needle in EXTERNAL_TYPES:
        src_line = (CTJS_DIR / file).read_text(encoding="utf-8").splitlines()[line - 1]
        if needle not in src_line:
            raise ValueError(f"{file}:{line} tidak memuat {needle!r}: {src_line.strip()!r}")
        fact = f"external_type({atom(name)})"
        out += [f"{fact}.", f"source({fact}, '{file}', {line})."]
    out += ["", "% --- callback_arg/4 ---"]
    for ca in CALLBACK_ARGS:
        if ca.trigger not in known:
            raise ValueError(f"trigger tidak dikenal di callback_arg: {ca.trigger}")
        src_line = (CTJS_DIR / ca.file).read_text(encoding="utf-8").splitlines()[ca.line - 1]
        if ca.needle not in src_line:
            raise ValueError(f"{ca.file}:{ca.line} tidak memuat {ca.needle!r}: {src_line.strip()!r}")
        fact = f"callback_arg({ca.trigger}, {ca.index if isinstance(ca.index, int) else atom(ca.index)}, {ca.name}, '{ca.type}')"
        out += [f"{fact}.", f"source({fact}, '{ca.file}', {ca.line})."]
    out.append("")
    return "\n".join(out)


def main() -> int:
    ap = argparse.ArgumentParser()
    ap.add_argument("--check", action="store_true")
    args = ap.parse_args()
    if not (CTJS_DIR / REGISTER_PATH).exists():
        print("vendor/ctjs belum ada; jalankan scripts/fetch_ctjs.sh", file=sys.stderr)
        return 1
    if problems := check_modifiers():
        print("\n".join(problems), file=sys.stderr)
        return 1
    text = generate()
    if args.check:
        return 0 if OUT_PATH.read_text(encoding="utf-8") == text else 1
    OUT_PATH.write_text(text, encoding="utf-8", newline="\n")
    n = len(parse_triggers((CTJS_DIR / REGISTER_PATH).read_text(encoding="utf-8")))
    print(f"{OUT_PATH.relative_to(ROOT)}: {n} trigger, {len(CALLBACK_ARGS)} callback_arg")
    return 0


if __name__ == "__main__":
    sys.exit(main())
