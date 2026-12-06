# Knowledge base CTJS 3.x

Fakta Prolog diambil dari source `Synnerz/ctjs` commit `0bbc75e` (`vendor/ctjs`). Setiap fakta punya
`source/3` (path relatif repo CTJS + nomor baris). Format: `docs/CONTRACTS.md`.

## Statistik

| File | Dihasilkan oleh | Isi | Jumlah |
|---|---|---|---|
| `facts/globals.pl` | `scripts/extract_globals.py` (T10) | `class/1` (kelas CTJS, `com.chattriggers.*`) | 61 |
| | | `global/1` (fungsi/objek prologue + kelas non-CTJS) | 33 |

Rincian `global/1` (33): 12 dari `global.x = ...` (`Java`, `sync`, `setTimeout`, `Priority`, `Console`,
`cancel`, `register`, `createCustomTrigger`, `easeOut`, `easeColor`, `print`, `println`), 1 dari
`Object.defineProperty(globalObject, "console", ...)` (`console`), 20 dari `loadClass` non-CTJS
(`ArrayList`, `HashMap`, `Keyboard` = `gg.essential.universal.UKeyboard`, `GL11`..`GL45`). Kelas non-CTJS
dicatat sebagai `global/1` agar tidak dianggap karangan; member-nya tidak dicek.

| `facts/triggers.pl` | `scripts/extract_triggers.py` (T12) | `trigger/2` (38 bawaan + 1 alias deprecated `renderworld`) | 39 |
| | | `callback_arg/4` (hanya argumen bertipe CTJS yang pasti) | 16 |

Semua 61 kelas CTJS punya file `.kt` di `src/main/kotlin/` (dicek saat T10).

## Trigger (T12)

- Nama trigger = nama fungsi `registerXxx` dalam huruf kecil (sama dengan `methodMap` di `Register.kt:7-11`),
  mis. `registerDrawBlockHighlight` → `drawblockhighlight`. `renderworld` adalah alias deprecated
  (`Register.kt:244`) ke `prerenderworld`; tetap valid saat runtime, jadi dicatat.
- PROJECT.md menyebut 38 trigger bawaan: cocok (39 fungsi dikurangi alias).
- Kelas trigger (`ChatTrigger`, `RegularTrigger`, `EventTrigger`, ...) tidak diekspos sebagai global; faktanya
  `method/4` dan `extends/2` untuk kelas-kelas ini (dan `CancellableEvent`, `ChatTrigger.Event`) dikerjakan T11,
  dibutuhkan R5. Modifier di KDoc "Available modifications" sudah dicek ada sebagai `fun` di kelasnya
  (`extract_triggers.check_modifiers`, nol masalah).
- `callback_arg`: indeks 0-based atau `last` (argumen terakhir; `chat` dan `actionbar` meneruskan variabel
  kriteria dulu, lalu event). KDoc "Passes through" tidak dipakai sebagai sumber karena tidak sesuai kode
  (mis. `guirender` sebenarnya mengirim `ctx, mouseX, mouseY, screen`); sumbernya pemanggil
  `TriggerType.X.triggerAll(...)`. Sengaja tidak ditulis (extractor akan memberi owner `?` → `UNRESOLVED`):
  `playerinteract[1]` (union Block/Entity/Item), `dropitem[2]` (CancellableEvent atau CallbackInfo),
  `entitydeath[0]` (`this` milik mixin, bukan pembungkus CTJS), semua `ci`/`cir` Mixin, dan argumen
  primitif/Minecraft (`ctx`, `screen`, `packet`, ...).

## Regenerasi

```
bash scripts/fetch_ctjs.sh
python scripts/extract_globals.py          # tulis kb/facts/globals.pl
python scripts/extract_globals.py --check  # exit 1 jika berkas tidak sesuai source
python scripts/extract_triggers.py         # tulis kb/facts/triggers.pl (juga mendukung --check)
```

`globals.pl` dan `triggers.pl` adalah berkas hasil generasi; jangan diedit manual.

## Catatan cakupan

`moduleProvidedLibs.js` tidak mendefinisikan global bawaan Rhino (`Packages`, `java`, `net`, `org`, `com`;
`Java` sendiri ada di file ini). Global bawaan Rhino/JS bukan bagian dari `global/1`; extractor (T30)
menanganinya lewat `js_builtins.py` dan `java_access`, sehingga R7 tidak boleh memberi `unknown_global` pada
mereka.
