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

Semua 61 kelas CTJS punya file `.kt` di `src/main/kotlin/` (dicek saat T10).

## Regenerasi

```
bash scripts/fetch_ctjs.sh
python scripts/extract_globals.py          # tulis kb/facts/globals.pl
python scripts/extract_globals.py --check  # exit 1 jika berkas tidak sesuai source
```

`globals.pl` adalah berkas hasil generasi; jangan diedit manual.

## Catatan cakupan

`moduleProvidedLibs.js` tidak mendefinisikan global bawaan Rhino (`Packages`, `java`, `net`, `org`, `com`;
`Java` sendiri ada di file ini). Global bawaan Rhino/JS bukan bagian dari `global/1`; extractor (T30)
menanganinya lewat `js_builtins.py` dan `java_access`, sehingga R7 tidak boleh memberi `unknown_global` pada
mereka.
