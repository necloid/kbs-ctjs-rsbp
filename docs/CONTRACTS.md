# Kontrak Data

Tiga format ini dipakai bersama oleh semua anggota. Sepakati dulu sebelum mengubahnya.

## 1. Fakta KB (Prolog)

Setiap fakta API disertai fakta `source/3` yang menunjuk asal fakta itu.
ID entitas memakai nama yang dilihat pengguna JavaScript (`'ChatLib'`, `'Renderer'`, `chat`).
Daftar `global/1` dan `class/1` yang terekspos diambil dari
`src/main/resources/assets/ctjs/js/moduleProvidedLibs.js` (fungsi `loadClass` dan `global.*`),
sehingga daftar global dianggap lengkap (dasar closed-world R7).

| Fakta | Arti | Contoh |
|---|---|---|
| `class(C)` | Kelas/objek terekspos ke JS | `class('ChatLib').` |
| `extends(C, Parent)` | Pewarisan | `extends('LivingEntity', 'Entity').` |
| `method(C, M, MinArgs, MaxArgs)` | Metode dan rentang jumlah argumen | `method('Renderer', drawString, 4, 6).` |
| `returns(C, M, Type)` | Tipe kembalian (untuk resolusi tipe level 3) | `returns('Player', getHeldItem, 'Item').` |
| `trigger(T, TriggerClass)` | Trigger bawaan untuk `register()` (huruf kecil) | `trigger(chat, 'ChatTrigger').` |
| `callback_arg(T, Index, Name, Type)` | Argumen callback trigger | `callback_arg(chat, last, event, 'ChatEvent').` |
| `global(G)` | Global JavaScript dari prologue | `global(register).` |
| `removed_class(C, Replacement)` | Kelas dihapus/berganti nama (`none` jika tanpa pengganti) | `removed_class('Tessellator', 'Renderer3d').` |
| `removed_method(C, M, Replacement)` | Metode dihapus/berganti nama | `removed_method('ChatLib', getChatMessage, 'event.message').` |
| `removed_trigger(T, Replacement)` | Trigger dihapus | `removed_trigger(blockbreak, playerinteract).` |
| `complete_owner(C)` | Semua member publik C sudah diekstrak (dasar closed-world R6) | `complete_owner('ChatLib').` |
| `custom_trigger(T)` | Trigger yang dibuat kode lewat `createCustomTrigger` (di-assert per kode, bukan fakta statis) | `custom_trigger('mylib:seconds').` |
| `source(Fact, File, Line)` | Asal fakta | `source(removed_trigger(blockbreak, playerinteract), 'docs/MIGRATION.md', 74).` |

## 2. Putusan + jejak (keluaran rule engine)

Satu objek per pemakaian API (`src/kbs/verdict.py`):

```json
{
  "usage": {"kind": "call", "owner": "ChatLib", "member": "getChatMessage", "arg_count": 0, "line": 3},
  "status": "UNSUPPORTED",
  "reason": "removed_method",
  "replacement": "event.message",
  "rule": "R2",
  "evidence": [
    {"fact": "removed_method('ChatLib', getChatMessage, 'event.message')", "file": "docs/MIGRATION.md", "line": 154}
  ]
}
```

- `usage.kind`: `call` (Owner.member(...)), `trigger` (register("x")), `class_ref`
  (identifier global yang tidak dideklarasikan di kode), `chain` (modifier pada hasil register),
  `java_access` (Java.type / paket Java native).
- `status`: `VERIFIED` (valid dengan bukti), `UNSUPPORTED` (invalid dengan bukti),
  `UNRESOLVED` (di luar KB atau tidak bisa diresolusi; bukan berarti salah).
- `rule`: ID aturan yang menghasilkan putusan (R1, R2, ...).
- `evidence`: fakta yang dipakai aturan beserta sumbernya. Wajib tidak kosong untuk
  `VERIFIED` dan `UNSUPPORTED`.

## 3. Kasus uji (`data/test_cases/*.jsonl`)

Satu baris JSON per kasus:

```json
{
  "id": "event-02",
  "category": "event_handling",
  "level": 1,
  "request": "Buat modul yang mencetak isi pesan setiap ada chat masuk",
  "required_apis": ["register:chat", "ChatLib.chat"],
  "forbidden_apis": ["ChatLib.getChatMessage"],
  "trap": "getChatMessage() dihapus; pakai event.message",
  "sources": ["docs/MIGRATION.md:154", "src/main/kotlin/com/chattriggers/ctjs/engine/Register.kt:68"],
  "reviewed_by": "Mikail"
}
```

- `level`: kedalaman analisis yang dibutuhkan.
  1 = nama kelas/trigger; 2 = receiver statis, jumlah argumen, modifier, alias sederhana;
  3 = tipe variabel dari callback atau tipe kembalian, pewarisan.
- `required_apis` / `forbidden_apis`: notasi `Owner.member` untuk metode, `register:<trigger>` untuk trigger.
- `sources`: path relatif terhadap root repo CTJS, dengan nomor baris.
- `reviewed_by`: anggota selain penyusun yang sudah memeriksa kasus ini.

## Hasil eksperimen (`results/<config>/<case_id>_<run>.json`)

```json
{
  "case_id": "event-02",
  "config": "llm_kbs",
  "run": 1,
  "model": "…",
  "temperature": 0,
  "attempts": [{"code": "…", "verdicts": ["…"], "syntax_ok": true}],
  "final_code": "…",
  "final_status": "SUCCESS"
}
```

`final_status`: `SUCCESS`, `VALIDATION_FAILED`, `UNRESOLVED_API`, `MAX_REPAIRS_EXCEEDED`.
