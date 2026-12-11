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
| | | `callback_arg/4` (argumen bertipe CTJS + `ctx` `GuiGraphicsExtractor`) | 19 |
| | | `external_type/1` (tipe non-CTJS pada callback) | 1 |

| `facts/methods.pl` | `scripts/extract_methods.py` (T11) | owner (61 `class/1` + 9 kelas trigger + 56 kelas bersarang + 5 supertipe) | 131 |
| | | `method/4` (termasuk 569 akses properti bean, 10 vararg `inf`) | 2257 |
| | | `extends/2` | 51 |
| | | `returns/3` (hanya tipe owner CTJS) | 639 |
| | | `complete_owner/1` (54 dari 61 `class/1`) | 86 |
| `signatures.json` | `scripts/extract_methods.py` | tanda tangan parameter + tipe (untuk `context_for` saja, tidak dipakai `rules.pl`) | 2335 |

| `facts/migration.pl` | `scripts/build_migration.py` (T13, tabel kurasi) | `removed_class/2` | 7 |
| | | `removed_method/3` | 62 |
| | | `removed_trigger/2` (31 tanpa pengganti + 5 dengan pengganti) | 36 |
| `migration_skipped.md` | `scripts/build_migration.py` (T13) | butir *Breaking Changes* yang dilewati, beserta alasan | 109 |

Semua 61 kelas CTJS punya file `.kt` di `src/main/kotlin/` (dicek saat T10).

## Migrasi (T13)

- Setiap butir `- ...` di `docs/MIGRATION.md` baris 54–216 tercatat sebagai fakta atau di `migration_skipped.md`
  (dicek `build_migration.check`). Baris 81 dan 144 sebagian menjadi fakta, sebagian dilewati.
- Skrip memastikan simbol yang "dihapus" memang tidak ada lagi di KB T10–T12, dan penggantinya ada. Dua butir
  bertentangan dengan source sekarang, jadi dilewati: `CancellableEvent` dimuat lagi lewat `loadClass` (baris 92),
  dan `Renderer.color()` masih ada dengan arti baru (baris 180).
- Format pengganti: nama method di kelas yang sama, `'Kelas.member'` jika pindah kelas, teks
  (`'event.message'`, `'Client.currentGui.set'`), atau `none`. Nama trigger ditulis huruf kecil.
- Owner kelas bersarang mengikuti T11: `Settings.skin.getCape()` → `removed_method('Settings.SkinWrapper', getCape, isCapeEnabled)`
  (`Settings.skin` punya `returns` ke `'Settings.SkinWrapper'`).

## Metode (T11)

Sumber: source Kotlin di `vendor/ctjs`, diparse dengan tree-sitter-kotlin. `api/ctjs.api` milik CTJS
**tidak** dipakai sebagai sumber: dump terakhir ada di commit `5cfb137`, `apiValidation` sudah dimatikan di
`build.gradle.kts`, dan 26 file API berubah sesudahnya. Dump hanya dipakai sebagai pembanding
(`--compare-api`, khusus file yang tidak berubah). Selisih yang tersisa semuanya bisa dijelaskan:
`toMC` (didapat lewat `extends(C, 'CTWrapper')`), `equals`/`hashCode`/`toString` data class (member
`Object`, lihat di bawah), dan `unwrap` (bridge sintetis dari method `protected`).

Pemetaan Kotlin → yang terlihat dari JS (detail di docstring `scripts/extract_methods.py`):
- `object X` (mis. `ChatLib`, `Player`) diekspos lewat `Packages[...]` sebagai kelas Java, jadi hanya member
  static yang dicatat: `@JvmStatic`, `const val`, `@JvmField`, `INSTANCE`. Di semua object yang diekspos,
  satu-satunya member publik yang terbuang karena ini adalah `CPS.init()` (override `Initializer`).
- `class X`: member publik instance + member companion `@JvmStatic` + field `Companion`. `override` tanpa
  visibilitas eksplisit mengikuti visibilitas induknya (mis. `Trigger.trigger` yang `internal` tidak dicatat).
- Jumlah argumen: `@JvmOverloads` → `[n - default, n]`; parameter default **tanpa** `@JvmOverloads` tidak
  opsional dari JS → `[n, n]`; vararg → `[n-1, inf]`; receiver fungsi extension dihitung. Overload digabung
  (Min terkecil, Max terbesar; celah arity tidak terwakili).
- Properti `val x` → `getX` 0..0 (+ `setX` 1..1 untuk `var` tanpa `private set`). Setiap getter tanpa argumen
  `getX`/`isX` juga menghasilkan akses properti `x` (aturan bean Rhino), ditulis `method(C, x, 0, 0)`.
- Kelas bersarang publik → owner `'Luar.Dalam'` dan member `method(Luar, 'Dalam', 0, 0)` +
  `returns(Luar, 'Dalam', 'Luar.Dalam')`. Entri enum → member static enum itu; enum juga mendapat
  `values`, `valueOf`, `getEntries`/`entries` (Kotlin 2.3).
- Owner di luar `class/1`: kelas trigger, `CTWrapper`, `ITriggerType`,
  `RootCommand`, `Trigger`, `ClassFilterTrigger`, dan kelas bersarang.
- `complete_owner` tidak diberikan untuk enum, owner dengan supertipe non-CTJS (`Trigger` : `Comparable`,
  `Gui` : `UScreen`, `Config` : `Vigilant`, `Toast` : Toast Minecraft, `TextComponent` : `Component`, ...),
  dan turunannya. Karena itu semua kelas trigger **tidak** complete.
- Tanda tangan parameter + tipe diekstrak ke `kb/signatures.json` (berisi `kind`, `params` dengan
  `name`/`type`/`optional`/`vararg`, `return_type`, dan `file`/`line` ke `vendor/ctjs` untuk setiap
  `method/4`). Berkas ini **hanya** dibaca oleh `KnowledgeBase.context_for` untuk menyusun konteks prompt
  dan tidak dimuat oleh `kb/rules.pl`.
- Member bawaan JVM `Object` (`toString`, `equals`, `hashCode`, `getClass`/`class`, `wait`, `notify*`) tidak
  dicatat karena tidak ada di source CTJS (lihat pertanyaan terbuka T11 di `docs/PROGRESS.md`).

## Trigger (T12)

- Nama trigger = nama fungsi `registerXxx` dalam huruf kecil (sama dengan `methodMap` di `Register.kt:7-11`),
  mis. `registerDrawBlockHighlight` → `drawblockhighlight`. `renderworld` adalah alias deprecated
  (`Register.kt:244`) ke `prerenderworld`; tetap valid saat runtime, jadi dicatat.
- Rencana proyek menyebut 38 trigger bawaan: cocok (39 fungsi dikurangi alias).
- Kelas trigger (`ChatTrigger`, `RegularTrigger`, `EventTrigger`, ...) tidak diekspos sebagai global; faktanya
  `method/4` dan `extends/2` untuk kelas-kelas ini (dan `CancellableEvent`, `ChatTrigger.Event`) dikerjakan T11,
  dibutuhkan R5. Modifier di KDoc "Available modifications" sudah dicek ada sebagai `fun` di kelasnya
  (`extract_triggers.check_modifiers`, nol masalah).
- `callback_arg`: indeks 0-based atau `last` (argumen terakhir; `chat` dan `actionbar` meneruskan variabel
  kriteria dulu, lalu event). KDoc "Passes through" tidak dipakai sebagai sumber karena tidak sesuai kode
  (mis. `guirender` sebenarnya mengirim `ctx, mouseX, mouseY, screen`); sumbernya pemanggil
  `TriggerType.X.triggerAll(...)`. Tipe non-CTJS yang dicatat eksplisit ditandai `external_type/1`
  (saat ini `'GuiGraphicsExtractor'` untuk `ctx` di `renderoverlay`, `guirender`, `postguirender`).
  Sengaja tidak ditulis (extractor akan memberi owner `?` → `UNRESOLVED`):
  `playerinteract[1]` (union Block/Entity/Item), `dropitem[2]` (CancellableEvent atau CallbackInfo),
  `entitydeath[0]` (`this` milik mixin, bukan pembungkus CTJS), semua `ci`/`cir` Mixin, dan argumen
  primitif/Minecraft lain (`screen`, `packet`, ...).

## Regenerasi

```
bash scripts/fetch_ctjs.sh
python scripts/extract_globals.py          # tulis kb/facts/globals.pl
python scripts/extract_globals.py --check  # exit 1 jika berkas tidak sesuai source
python scripts/extract_triggers.py         # tulis kb/facts/triggers.pl (juga mendukung --check)
python scripts/extract_methods.py          # tulis kb/facts/methods.pl + kb/signatures.json (--check, --compare-api)
python scripts/build_migration.py          # tulis kb/facts/migration.pl + kb/migration_skipped.md (--check)
python scripts/validate_kb.py              # T14: exit 1 jika ada pelanggaran (juga dijalankan di pytest)
```

`globals.pl`, `triggers.pl`, `methods.pl`, `signatures.json`, `migration.pl`, dan `migration_skipped.md`
adalah berkas hasil generasi; jangan diedit manual (untuk T13, ubah tabel kurasi di
`scripts/build_migration.py`).

## Catatan cakupan

`moduleProvidedLibs.js` tidak mendefinisikan global bawaan Rhino (`Packages`, `java`, `net`, `org`, `com`;
`Java` sendiri ada di file ini). Global bawaan Rhino/JS bukan bagian dari `global/1`; extractor (T30)
menanganinya lewat `js_builtins.py` dan `java_access`, sehingga R7 tidak boleh memberi `unknown_global` pada
mereka.
