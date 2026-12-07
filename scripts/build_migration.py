#!/usr/bin/env python3
"""T13: anotasi docs/MIGRATION.md (bagian Breaking Changes) -> kb/facts/migration.pl
dan kb/migration_skipped.md.

Ini TABEL KURASI, bukan parser: setiap butir MIGRATION.md dibaca manual lalu dicatat sebagai
fakta (ENTRIES) atau dilewati dengan alasan (SKIPPED). Skrip ini memeriksa:
  - setiap `needle` (nama lama) benar-benar ada di baris MIGRATION.md yang dikutip;
  - setiap butir (`- ...`) di Breaking Changes (baris 54-216) tercatat sebagai fakta atau skip;
  - simbol yang "dihapus" memang tidak ada lagi di KB hasil T10-T12 (globals/methods/triggers.pl);
  - pengganti yang berupa member kelas yang sama / trigger / kelas memang ada di KB
    (kecuali yang tercantum di UNVERIFIED_REPLACEMENTS beserta alasannya).

Format pengganti (argumen terakhir):
  - removed_trigger: nama trigger huruf kecil, atau `none`;
  - removed_class: nama kelas JS, atau teks pengganti ('event.message'), atau `none`;
  - removed_method: nama method di kelas yang sama, atau 'Kelas.member' bila pindah kelas,
    atau teks pengganti, atau `none`.

Pemakaian: python scripts/build_migration.py [--check]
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

MIGRATION = "docs/MIGRATION.md"
OUT_FACTS = ROOT / "kb" / "facts" / "migration.pl"
OUT_SKIPPED = ROOT / "kb" / "migration_skipped.md"
FACTS_DIR = ROOT / "kb" / "facts"
FIRST_LINE, LAST_LINE = 54, 216  # "### Large API Changes" s.d. akhir "### API-Specific Changes"


@dataclass(frozen=True)
class Entry:
    kind: str  # removed_class | removed_method | removed_trigger
    args: tuple[str, ...]
    line: int
    needle: str  # nama lama seperti tertulis di MIGRATION.md


@dataclass(frozen=True)
class Skip:
    line: int
    item: str
    reason: str


def T(old: str, new: str, line: int) -> Entry:
    return Entry("removed_trigger", (old.lower(), new.lower()), line, old)


def C(old: str, new: str, line: int) -> Entry:
    return Entry("removed_class", (old, new), line, old)


def M(owner: str, old: str, new: str, line: int, needle: str | None = None) -> Entry:
    return Entry("removed_method", (owner, old, new), line, needle or old)


_REMOVED_TRIGGERS_72 = (
    "screenshotTaken pickupItem chatComponentClicked chatComponentHovered renderSlot guiDrawBackground "
    "renderBossHealth renderDebug renderCrosshair renderHotbar renderExperience renderArmor renderHealth "
    "renderFood renderMountHealth renderAir renderPortal renderJumpBar renderChat renderHelmet renderHand "
    "renderScoreboard renderTitle preItemRender renderItemIntoGui noteBlockPlay noteBlockChange "
    "renderItemOverlayIntoGui renderSlotHighlight postRenderEntity postRenderTileEntity"
).split()

ENTRIES: tuple[Entry, ...] = (
    # --- Large API Changes: method server-side dihapus (tanpa pengganti)
    *(M("Entity", m, "none", 60) for m in (
        "setAir dropItem setIsOutsideBorder setPosition setAngles setOnFire extinguish move setIsSilent "
        "addVelocity setIsSneaking setIsSprinting setIsInvisible").split()),
    *(M("LivingEntity", m, "none", 61) for m in "addPotionEffect clearPotionEffects setHP setAbsorption".split()),
    M("Settings", "setDifficulty", "none", 62),
    M("World", "getSeed", "none", 63),
    M("World", "getType", "none", 63),
    M("Particle", "multiplyVelocity", "none", 64),
    # --- Triggers
    *(T(t, "none", 72) for t in _REMOVED_TRIGGERS_72),
    T("attackEntity", "playerInteract", 74),
    T("hitBlock", "playerInteract", 74),
    T("blockBreak", "playerInteract", 74),
    T("guiMouseRelease", "guiMouseClick", 74),
    T("renderTileEntity", "renderBlockEntity", 79),
    M("ClassFilterTrigger", "setPacketClass", "setFilteredClass", 80),
    M("ClassFilterTrigger", "setPacketClasses", "setFilteredClasses", 80),
    C("EventLib", "event.message", 81),
    # --- Message / TextComponent
    C("Message", "TextComponent", 94),
    # --- Entity, LivingEntity, TileEntity
    M("Entity", "getRider", "getRiders", 107),
    M("Entity", "isAirborne", "none", 108),
    C("EntityLivingBase", "LivingEntity", 111),
    M("LivingEntity", "getItemInSlot", "getStackInSlot", 112),
    C("TileEntity", "BlockEntity", 113),
    # --- PotionEffect, Item
    M("PotionEffect", "isDurationMax", "isInfinite", 116),
    M("Item", "isDamagable", "isDamageable", 119),
    M("Item", "getRawNBT", "getNBT", 120),
    # --- Chunk, Block, BlockFace, BlockType
    M("Chunk", "getAllTileEntities", "getAllBlockEntities", 125),
    M("Chunk", "getAllTilesEntitiesOfType", "getAllBlockEntitiesOfType", 126),
    M("Block", "getMetadata", "none", 128),
    M("Block", "isPowered", "isReceivingPower", 129),
    M("Block", "getRedstoneStrength", "getReceivingPower", 129),
    M("BlockFace", "fromMCEnumFacing", "fromMC", 131),
    M("BlockType", "getDefaultMetadata", "none", 133),
    M("BlockType", "getHarvestLevel", "none", 133),
    # --- Scoreboard
    M("Scoreboard", "getScoreboardTitle", "getTitle", 135),
    M("Scoreboard.Score", "getPoints", "getScore", 139),
    M("Scoreboard.Score", "setPoints", "setScore", 139),
    # --- Settings (objek `skin`/`video` bertipe Settings.SkinWrapper/VideoWrapper)
    M("Settings.SkinWrapper", "getCape", "isCapeEnabled", 144),
    M("Settings.VideoWrapper", "getGraphics", "getGraphicsMode", 145, "video.getGraphics"),
    M("Settings.VideoWrapper", "get3dAnaglyph", "none", 146, "video.get3dAnaglyph"),
    # --- ChatLib, Player, World
    M("ChatLib", "getChatMessage", "event.message", 154),
    M("Player", "getRawYaw", "none", 156),
    M("World", "getAllTileEntities", "getAllBlockEntities", 164),
    M("World", "getAllTilesEntitiesOfType", "getAllBlockEntitiesOfType", 165),
    # --- Display
    C("DisplayLine", "Text", 172),
    # --- Renderer / Tessellator
    C("Tessellator", "Renderer3d", 179),
    M("Renderer", "drawShape", "Shape.draw", 181),
    M("Renderer", "getDrawMode", "begin", 188),
    M("Renderer", "setDrawMode", "begin", 188),
    M("Renderer", "retainTransforms", "none", 189),
    M("Renderer", "enableAlpha", "none", 191),
    M("Renderer", "disableAlpha", "none", 191),
    # --- Gui / GuiHandler
    C("GuiHandler", "Client.currentGui.set", 193),
    M("Gui", "isControlDown", "hasControlDown", 194),
    M("Gui", "isAltDown", "hasAltDown", 194),
    M("Gui", "isShiftDown", "hasShiftDown", 194),
    # --- TabList, Client, Config, ChatTriggers
    M("TabList", "getHeaderMessage", "getHeaderComponent", 200),
    M("TabList", "getFooterMessage", "getFooterComponent", 201),
    M("Client", "getChatGUI", "getChatGui", 211),
    M("Config", "modulesFolder", "ChatTriggers.MODULES_FOLDER", 213),
    M("ChatTriggers", "loadCT", "load", 214),
    M("ChatTriggers", "unloadCT", "unload", 214),
)

# Pengganti yang tidak bisa dicek ke KB, beserta alasannya.
UNVERIFIED_REPLACEMENTS = {
    "event.message": "akses properti pada argumen event `chat`; `ChatTrigger.Event.message` ada di methods.pl",
    "Client.currentGui.set": "rantai properti; `Client.currentGui` lalu `set` (bukan satu member)",
    "hasControlDown": "diwarisi dari `Screen` Minecraft (Gui : UScreen), tidak ada di source CTJS",
    "hasAltDown": "diwarisi dari `Screen` Minecraft (Gui : UScreen), tidak ada di source CTJS",
    "hasShiftDown": "diwarisi dari `Screen` Minecraft (Gui : UScreen), tidak ada di source CTJS",
}

# Butir yang sebagian jadi fakta dan sebagian dilewati.
PARTIAL_LINES = {81, 144}

GROUP = "judul kelompok; butir-butir di bawahnya dicatat sendiri"
BEHAVIOR = "perubahan perilaku/argumen/tipe kembalian, bukan API yang dihapus atau berganti nama"
ADDITION = "penambahan API, bukan penghapusan"

SKIPPED: tuple[Skip, ...] = (
    Skip(58, "Wrapper MC punya `.toMC()`", ADDITION),
    Skip(59, "Method server-side dihapus (pengantar)", GROUP),
    Skip(65, "Method yang dulu mengembalikan string/angka kini mengembalikan enum", BEHAVIOR),
    Skip(71, "Triggers", GROUP),
    Skip(73, "Penjelasan trigger yang dihapus (pakai Mixin)", "penjelasan butir 72; faktanya ada di baris 72"),
    Skip(75, "`playerInteract` meneruskan objek sebagai argumen kedua", BEHAVIOR),
    Skip(76, "`guiMouseClick` menerima boolean tambahan", BEHAVIOR),
    Skip(77, "`guiMouseDrag` menerima dua delta", BEHAVIOR),
    Skip(78, "`guiOpened` menerima `Screen`", BEHAVIOR),
    Skip(81, "`event.message` mengembalikan `TextComponent` dengan `getFormattedText()`/`getUnformattedText()`",
         BEHAVIOR + "; bagian `EventLib` dicatat sebagai removed_class"),
    Skip(82, "`serverConnect`/`serverDisconnect` tanpa event", BEHAVIOR),
    Skip(83, "`scrolled` meneruskan jumlah scroll", BEHAVIOR),
    Skip(84, "`dropItem` parameter berubah", BEHAVIOR),
    Skip(85, "Detail parameter baru `dropItem`", BEHAVIOR),
    Skip(86, "Detail parameter lama `dropItem`", BEHAVIOR),
    Skip(87, "`renderEntity` tanpa posisi", BEHAVIOR),
    Skip(88, "`spawnParticle` tanpa tipe partikel", BEHAVIOR),
    Skip(89, "`renderOverlay` tanpa event", BEHAVIOR),
    Skip(90, "`itemTooltip` menerima list `TextComponent`", BEHAVIOR),
    Skip(91, "Semua kelas Trigger dihapus dari namespace global",
         "nama kelas lama tidak disebut di MIGRATION.md (tidak bisa dipastikan dari source); nama yang tidak "
         "ada di global/1 sudah ditangani R7 (`unknown_global`)"),
    Skip(92, "`CancellableEvent` dihapus dari scope global",
         "BERTENTANGAN dengan source sekarang: `CancellableEvent` di-loadClass lagi di moduleProvidedLibs.js "
         "(class/1 dari T10), jadi tidak boleh ditulis removed_class"),
    Skip(93, "`Message`/`TextComponent`", GROUP),
    Skip(95, "`TextComponent` mengimplementasi `List<NativeObject>`", BEHAVIOR),
    Skip(96, "`TextComponent` immutable, pakai `withText()`", BEHAVIOR),
    Skip(97, "Perintah `/ct`", "perintah chat in-game, bukan API JavaScript"),
    Skip(98, "Hapus `/ct copy`; ganti `Client.copy(text)`", "perintah chat in-game, bukan API JavaScript"),
    Skip(99, "Alias `/ct` dihapus", "perintah chat in-game, bukan API JavaScript"),
    Skip(100, "`/ct reload`", "perintah chat in-game, bukan API JavaScript"),
    Skip(101, "`/ct file`", "perintah chat in-game, bukan API JavaScript"),
    Skip(102, "`/ct settings`, `/ct setting`", "perintah chat in-game, bukan API JavaScript"),
    Skip(103, "`/ct sim`", "perintah chat in-game, bukan API JavaScript"),
    Skip(104, "`/ct files` membuka folder modules", "perintah chat in-game, bukan API JavaScript"),
    Skip(105, "`/ct console` membuka konsol JS", "perintah chat in-game, bukan API JavaScript"),
    Skip(106, "`Entity`", GROUP),
    Skip(109, "`getDimension()` mengembalikan enum", BEHAVIOR),
    Skip(110, "`LivingEntity`", GROUP),
    Skip(114, "`PotionEffect`", GROUP),
    Skip(115, "API `PotionEffect` dirombak", BEHAVIOR + "; tidak menyebut member yang dihapus"),
    Skip(117, "`Item`", GROUP),
    Skip(118, "API `Item` dipecah menjadi `Item` dan `ItemType`", BEHAVIOR + "; tidak menyebut member yang dihapus"),
    Skip(121, "`Item` tidak bisa membungkus stack kosong", BEHAVIOR),
    Skip(122, "`NBTTagList.removeTag()` membungkus hasil", BEHAVIOR),
    Skip(123, "`NBTTagCompound.getTag()`/`getTagList()` membungkus hasil", BEHAVIOR),
    Skip(124, "`Chunk`", GROUP),
    Skip(127, "`Block`", GROUP),
    Skip(130, "`BlockFace`", GROUP),
    Skip(132, "Nilai enum `BlockFace` kini UPPER_CASE",
         "nama nilai enum lama tidak disebut, jadi tidak bisa dijadikan fakta"),
    Skip(134, "`Scoreboard`", GROUP),
    Skip(136, "`Scoreboard.getTitle()` mengembalikan `TextComponent`", BEHAVIOR),
    Skip(137, "`Score`", GROUP),
    Skip(138, "`Score` kini mutable", BEHAVIOR),
    Skip(140, "Tambah `addLine()`, `createTeam()`, ...", ADDITION),
    Skip(141, "`getLines` diurutkan menurun", BEHAVIOR),
    Skip(142, "`Book` memakai `TextComponent`", BEHAVIOR + "; penghapusan `Message` dicatat di baris 94"),
    Skip(143, "`Settings`", GROUP),
    Skip(144, "Semua method objek `skin` diganti nama",
         "hanya contoh `getCape()` -> `isCapeEnabled()` yang disebut (dicatat sebagai fakta); nama lama "
         "method lain tidak disebut, jadi tidak ditulis"),
    Skip(147, "Return value beberapa method menjadi enum (pengantar)", GROUP),
    Skip(148, "`video.getGraphicsMode()` mengembalikan enum", BEHAVIOR),
    Skip(149, "`video.getClouds()` mengembalikan enum", BEHAVIOR),
    Skip(150, "`video.getParticles()` mengembalikan enum", BEHAVIOR),
    Skip(151, "`chat.getVisibility()` mengembalikan enum", BEHAVIOR),
    Skip(152, "`ChatLib`", GROUP),
    Skip(153, "`clearChat()` tanpa argumen ID", BEHAVIOR + " (jumlah argumen ditangani R3 lewat method/4)"),
    Skip(155, "`Player`", GROUP),
    Skip(157, "`getUUID()` mengembalikan `UUID`", BEHAVIOR),
    Skip(158, "`lookingAt()` mengembalikan null", BEHAVIOR),
    Skip(159, "`Player.draw()` menerima objek", BEHAVIOR),
    Skip(160, "`PlayerMP.draw()` menerima objek", BEHAVIOR),
    Skip(161, "`World`", GROUP),
    Skip(162, "Semua method terkait `Sound` di `World` dihapus",
         "nama method yang dihapus tidak disebut, jadi tidak bisa dijadikan fakta"),
    Skip(163, "`getDifficulty()` mengembalikan `Settings.Difficulty?`", BEHAVIOR),
    Skip(166, "`Sound`", GROUP),
    Skip(167, "Hapus `priority`",
         "opsi di objek konfigurasi konstruktor `Sound`, bukan member kelas"),
    Skip(168, "`attenuation` kini jarak; tambah `attenuationType`", BEHAVIOR),
    Skip(169, "`setCategory` menerima `Sound.Category`", BEHAVIOR),
    Skip(170, "`KeyBind.register...()` mengembalikan `KeyBind`", BEHAVIOR),
    Skip(171, "`Display`", GROUP),
    Skip(173, "`draw()` harus dipanggil manual", BEHAVIOR),
    Skip(174, "`Text`", GROUP),
    Skip(175, "Tambah warna latar dan alignment", ADDITION),
    Skip(176, "`Image`", GROUP),
    Skip(177, "Konstruktor deprecated dihapus", "konstruktor; kontrak belum punya fakta untuk `new X(...)`"),
    Skip(178, "`Renderer`/`Tessellator`", GROUP),
    Skip(180, "`Renderer.color()` diganti `Renderer.getColor()`",
         "`color()` MASIH ADA dengan arti baru (method('Renderer', color, ...) di methods.pl), jadi tidak "
         "boleh ditulis removed_method; perubahan arti tidak bisa dideteksi aturan"),
    Skip(182, "`begin()` tidak lagi translate ke kamera", BEHAVIOR),
    Skip(183, "`begin()` menerima `VertexFormat` opsional", BEHAVIOR),
    Skip(184, "`drawString` menerima `color` opsional", BEHAVIOR + " (jumlah argumen ditangani R3)"),
    Skip(185, "`drawPlayer` menerima objek", BEHAVIOR),
    Skip(186, "Argumen `drawMode` `drawLine()` dihapus", BEHAVIOR + " (jumlah argumen ditangani R3)"),
    Skip(187, "Argumen `drawMode` `drawCircle()` dihapus", BEHAVIOR + " (jumlah argumen ditangani R3)"),
    Skip(190, "Rendering `Renderer3d` sebaiknya di `postRenderWorld`", "saran, bukan perubahan API"),
    Skip(192, "`Gui`/`GuiHandler`", GROUP),
    Skip(195, "`register...()` mengembalikan `Gui`", BEHAVIOR),
    Skip(196, "Trigger `mouseDragged` tanpa `timeSinceLastClick`", BEHAVIOR),
    Skip(197, "`addButton` mengembalikan ID", BEHAVIOR),
    Skip(198, "Sejumlah method draw di `Gui` dihapus",
         "nama method yang dihapus tidak disebut, jadi tidak bisa dijadikan fakta"),
    Skip(199, "`TabList`", GROUP),
    Skip(202, "Tambah `addName()`, `getList()`, `removeNames()`", ADDITION),
    Skip(203, "`getNames()` mengembalikan list `Name`", BEHAVIOR),
    Skip(204, "Tambah `Name`", ADDITION),
    Skip(205, "`Name` mirip `Scoreboard.Score`", ADDITION),
    Skip(206, "Method `Name`", ADDITION),
    Skip(207, "`Team`", GROUP),
    Skip(208, "Visibility `Team` mengembalikan enum", BEHAVIOR),
    Skip(209, "Tambah `setColor()`", ADDITION),
    Skip(210, "`Client`", GROUP),
    Skip(212, "`Server.getPing()` mengembalikan -1", BEHAVIOR),
    Skip(215, "Provided JS API", GROUP),
    Skip(216, "`print` dipecah menjadi `print` dan `println`", BEHAVIOR + "; keduanya ada di global/1"),
)


# ---------------------------------------------------------------- pemeriksaan

def migration_lines() -> list[str]:
    return (CTJS_DIR / MIGRATION).read_text(encoding="utf-8").splitlines()


def bullet_lines() -> list[int]:
    lines = migration_lines()
    return [i for i in range(FIRST_LINE, LAST_LINE + 1) if lines[i - 1].lstrip().startswith("- ")]


def atom(s: str) -> str:
    return s if re.fullmatch(r"[a-z]\w*", s) else f"'{s}'"


def _kb_text() -> str:
    return "\n" + "\n".join(
        (FACTS_DIR / f).read_text(encoding="utf-8") for f in ("globals.pl", "methods.pl", "triggers.pl"))


def _has_method(kb: str, owner: str, member: str) -> bool:
    return re.search(rf"\nmethod\({re.escape(atom(owner))}, {re.escape(atom(member))}, ", kb) is not None


def _has_owner(kb: str, owner: str) -> bool:
    return re.search(rf"\n(class|method|extends)\({re.escape(atom(owner))}[,)]", kb) is not None


def _has_trigger(kb: str, t: str) -> bool:
    return re.search(rf"\ntrigger\({re.escape(t)}, ", kb) is not None


def check() -> list[str]:
    lines = migration_lines()
    kb = _kb_text()
    problems = []
    for e in ENTRIES:
        if e.needle not in lines[e.line - 1]:
            problems.append(f"{MIGRATION}:{e.line} tidak memuat {e.needle!r}")
        if e.kind == "removed_trigger":
            old, new = e.args
            if _has_trigger(kb, old):
                problems.append(f"trigger {old} masih ada di triggers.pl")
            if new != "none" and not _has_trigger(kb, new):
                problems.append(f"trigger pengganti {new} tidak ada")
        elif e.kind == "removed_class":
            old, new = e.args
            if _has_owner(kb, old):
                problems.append(f"kelas {old} masih ada di KB")
            if new != "none" and new not in UNVERIFIED_REPLACEMENTS and not _has_owner(kb, new):
                problems.append(f"kelas pengganti {new} tidak ada")
        else:
            owner, old, new = e.args
            if not _has_owner(kb, owner):
                problems.append(f"owner {owner} tidak ada di KB")
            if _has_method(kb, owner, old):
                problems.append(f"{owner}.{old} masih ada di methods.pl")
            if new == "none" or new in UNVERIFIED_REPLACEMENTS:
                continue
            if "." in new:
                o2, m2 = new.split(".", 1)
                if not _has_method(kb, o2, m2):
                    problems.append(f"pengganti {new} tidak ada di methods.pl")
            elif not _has_method(kb, owner, new):
                problems.append(f"pengganti {owner}.{new} tidak ada di methods.pl")
    bullets = set(bullet_lines())
    covered = {e.line for e in ENTRIES} | {s.line for s in SKIPPED}
    for ln in sorted(bullets - covered):
        problems.append(f"{MIGRATION}:{ln} belum dicatat sebagai fakta atau skip")
    for ln in sorted(covered - bullets):
        problems.append(f"{MIGRATION}:{ln} bukan butir Breaking Changes")
    both = ({e.line for e in ENTRIES} & {s.line for s in SKIPPED}) - PARTIAL_LINES
    for ln in sorted(both):
        problems.append(f"{MIGRATION}:{ln} tercatat sebagai fakta dan skip (tambahkan ke PARTIAL_LINES?)")
    seen = set()
    for e in ENTRIES:
        if (e.kind, e.args[:-1]) in seen:
            problems.append(f"fakta ganda: {e}")
        seen.add((e.kind, e.args[:-1]))
    return problems


# ---------------------------------------------------------------- keluaran

def render_facts() -> str:
    out = [
        "% GENERATED oleh scripts/build_migration.py (T13). Jangan diedit manual; ubah tabel di skrip.",
        f"% Sumber: {MIGRATION} (Breaking Changes) @ vendor/ctjs. Butir yang dilewati: kb/migration_skipped.md.",
        "% Pengganti `none` = dihapus tanpa pengganti. Rantai A -> B -> C ditelusuri aturan R2.",
        "",
    ]
    for kind in ("removed_class", "removed_method", "removed_trigger"):
        out.append(f"% --- {kind}/{2 if kind != 'removed_method' else 3} ---")
        for e in (x for x in ENTRIES if x.kind == kind):
            fact = f"{kind}({', '.join(atom(a) for a in e.args)})"
            out += [f"{fact}.", f"source({fact}, '{MIGRATION}', {e.line})."]
        out.append("")
    return "\n".join(out)


def render_skipped() -> str:
    lines = migration_lines()
    out = [
        "# Butir MIGRATION.md yang tidak dijadikan fakta (T13)",
        "",
        "<!-- GENERATED oleh scripts/build_migration.py. Jangan diedit manual; ubah tabel SKIPPED di skrip. -->",
        "",
        f"Sumber: `vendor/ctjs/{MIGRATION}`, bagian *Breaking Changes* (baris {FIRST_LINE}–{LAST_LINE}). Setiap butir",
        "tercatat sebagai fakta di `kb/facts/migration.pl` atau di daftar ini. Butir yang sebagian menjadi fakta:",
        ", ".join(f"baris {n}" for n in sorted(PARTIAL_LINES)) + ".",
        "",
        "Pengganti yang tidak bisa dicek ke KB (tetap ditulis sebagai fakta):",
        "",
    ]
    for k, v in UNVERIFIED_REPLACEMENTS.items():
        out.append(f"- `{k}`: {v}")
    out += ["", "| Baris | Butir | Alasan dilewati |", "|---|---|---|"]
    for s in SKIPPED:
        assert lines[s.line - 1].lstrip().startswith("- ")
        out.append(f"| {s.line} | {s.item} | {s.reason} |")
    out.append("")
    return "\n".join(out)


def main() -> int:
    ap = argparse.ArgumentParser()
    ap.add_argument("--check", action="store_true", help="exit 1 jika berkas hasil tidak sesuai")
    args = ap.parse_args()
    if not (CTJS_DIR / MIGRATION).exists():
        print("vendor/ctjs belum ada; jalankan scripts/fetch_ctjs.sh", file=sys.stderr)
        return 1
    if problems := check():
        print("\n".join(problems), file=sys.stderr)
        return 1
    facts, skipped = render_facts(), render_skipped()
    if args.check:
        ok = OUT_FACTS.read_text(encoding="utf-8") == facts and OUT_SKIPPED.read_text(encoding="utf-8") == skipped
        return 0 if ok else 1
    OUT_FACTS.write_text(facts, encoding="utf-8", newline="\n")
    OUT_SKIPPED.write_text(skipped, encoding="utf-8", newline="\n")
    counts = {k: sum(e.kind == k for e in ENTRIES) for k in ("removed_class", "removed_method", "removed_trigger")}
    print(f"{OUT_FACTS.relative_to(ROOT)}: {counts}; {len(SKIPPED)} butir dilewati")
    return 0


if __name__ == "__main__":
    sys.exit(main())
