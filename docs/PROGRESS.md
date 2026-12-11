# Progress

Status: `todo` | `in_progress` | `review` (menunggu review manusia) | `blocked` | `done`.
Diupdate oleh anggota tim di akhir setiap tugas.

| ID | Label | Tugas | Pemilik, dependensi | Status | Catatan |
|---|---|---|---|---|---|
| T00 | HUMAN | Push repo dan setup lokal | FY | todo | |
| T01 | HUMAN | Rapat kontrak | semua | todo | |
| T02 | HUMAN | Konfirmasi model LLM | MH | todo | |
| T10 | AGENT | Daftar global dan kelas terekspos | MK, T01 | done | 61 `class` + 33 `global` di `kb/facts/globals.pl`, semua ber-`source/3` (baris di `moduleProvidedLibs.js`); skrip `scripts/extract_globals.py`, test `tests/test_extract_globals.py`. Review: kelas non-CTJS (GL11, ArrayList, Keyboard) dicatat sebagai `global`; `console` ikut ditambahkan (baris 243). |
| T11 | AGENT+REVIEW | Metode, argumen, pewarisan, tipe kembalian | MK, T10 | review | `kb/facts/methods.pl`: 131 owner, 2257 `method/4`, 51 `extends/2`, 639 `returns/3`, 86 `complete_owner/1`, semua ber-`source/3`; `kb/signatures.json`: 2335 tanda tangan parameter+tipe (hanya untuk konteks, tidak dipakai `rules.pl`); skrip `scripts/extract_methods.py` (tree-sitter-kotlin; `api/ctjs.api` basi, hanya pembanding), test `tests/test_extract_methods.py`. Review: pertanyaan terbuka T11 + cek 10 metode acak (DoD) oleh anggota lain. |
| T12 | AGENT | Trigger dan argumen callback | MK, T10 | done | 39 `trigger/2` (38 + alias `renderworld`), 19 `callback_arg/4` (termasuk `ctx` `GuiGraphicsExtractor` di `renderoverlay`/`guirender`/`postguirender`), dan 1 `external_type/1` di `kb/facts/triggers.pl`, semua ber-`source/3`; skrip `scripts/extract_triggers.py`, test `tests/test_extract_triggers.py`. Review: lihat pertanyaan terbuka T12. |
| T13 | AGENT+REVIEW | Anotasi MIGRATION.md | MK koordinator; butir dibagi 4 orang, T01 | review | `kb/facts/migration.pl`: 7 `removed_class`, 62 `removed_method`, 36 `removed_trigger`, semua ber-`source/3` ke `docs/MIGRATION.md`; 109 butir lain di `kb/migration_skipped.md` beserta alasan. Tabel kurasi `scripts/build_migration.py` mengecek cakupan semua butir, nama lama di baris yang dikutip, dan konsistensi dengan KB T10–T12; test `tests/test_build_migration.py`. Dibuat di atas branch T11 (belum di-merge). Review: pertanyaan terbuka T13; pembagian butir ke 4 orang belum dilakukan. |
| T14 | AGENT | Validator KB | MK, T10–T13 | done | `scripts/validate_kb.py` (tanpa Prolog): source/3 dua arah + file/baris valid, fakta ganda, konflik `removed_*`, rujukan `extends`/`trigger`/`returns`/`callback_arg` ke owner yang ada, Min≤Max, `complete_owner` konsisten. 3287 fakta, 0 pelanggaran; test `tests/test_validate_kb.py`. `kb/facts/examples.pl` dihapus (9 duplikat; `trigger(playerinteract, 'Trigger')` di sana salah, yang benar `EventTrigger`). Dikerjakan sebelum T11/T13 di-review (mode otomatis). |
| T20 | AGENT | Implementasi aturan R0–R7 | AD, T01; fakta contoh cukup untuk mulai | done | `kb/rules.pl`: `verdict/6` deterministik, urutan R0→R2→R7→R4/R5→R1/R3→R6→R0; fakta closed-world di `kb/facts/closed_world.pl`; fakta bisa dialihkan lewat env `KBS_FACTS`. `tests/test_rules.py` (fixture `tests/fixtures/rules_facts.pl`): ≥2 positif + 1 negatif per aturan. Review: pertanyaan terbuka T20 (termasuk perubahan 1 test skeleton). |
| T21 | AGENT | Jembatan Python | AD, T20 | done | `src/kbs/kb.py` dengan pyswip (jalan di Windows, tanpa fallback subprocess): `check`, `check_all`, `hallucination_type`, `assert/retract_custom_triggers`, `context_for` (format 10.2, deterministik). `tests/test_kb.py`: contoh 1–7 bagian 6.2 pada KB asli, termasuk file/baris bukti. Akses properti `N.p` dipetakan ke `call(N, p, none)` (rencana proyek bagian 7); `rules.pl` menerima `none`. Bukti custom trigger bersumber `<code>` + baris usage. |
| T22 | AGENT | Final replacement & jenis halusinasi | AD, T20 | done | Dikerjakan di branch T20 (dibutuhkan R2): `final_replacement/3` (pengaman siklus), `hallucination_type/2` (outdated jika R2, selain itu invented; hanya untuk `unsupported`). Test rantai 2 langkah (kelas, trigger, method) dan siklus di `tests/test_rules.py`. |
| T30 | AGENT | Extractor level 1 | MH, T01 | done | `src/kbs/extractor.py` (tree-sitter-javascript) + `src/kbs/js_builtins.py`: trigger, custom trigger, class_ref (dedup per baris), java_access. T30–T32 dikerjakan bersama di branch `t30-extractor`. |
| T31 | AGENT | Extractor level 2 | MH, T30 | done | `call` dengan jumlah argumen, akses properti (`arg_count` None), chain (langsung dan lewat variabel), alias `const R = Renderer`, nomor baris per usage. |
| T32 | AGENT | Extractor level 3 | MH, T31, T21 | done | Scope per fungsi; tipe dari `callback_arg` (indeks atau `last`), `returns/3` (dengan pewarisan, `KnowledgeBase.return_type`), `new X()`, rantai `A.b().c()`; variabel di-assign ulang → `?`. `tests/test_extractor.py`: 19 test termasuk `entity.getPos()` (6.2 contoh 2) ke KB asli. |
| T33 | AGENT | Backend LLM | MH, T02 | review | `DeepSeekBackend` di `src/kbs/llm.py` (klien `openai`, key hanya dari env, cache `results/_cache/<sha256>.json` berisi request + respons mentah), `extract_code`, `MockBackend` (balasan berurutan). `tests/test_llm.py` dengan klien tiruan. **DoD belum lengkap:** panggilan nyata belum dilakukan (`DEEPSEEK_API_KEY` belum di-set, dan butuh persetujuan biaya); dilakukan bersama T50. |
| T34 | AGENT | Pipeline tiga konfigurasi | MH, T21, T30, T33 | review | `src/kbs/pipeline.py` (`run_case`, `node --check`, verdict + `hallucination_type` per attempt, loop perbaikan `llm_kbs`), `src/kbs/context.py` (pemilihan nama + `data/context/<id>.txt`), `src/kbs/run.py` (CLI; backend `deepseek` butuh `--yes`), `prompts/*.txt`. `tests/test_pipeline.py`: G1 tercapai dengan `MockBackend`. G2 menunggu T50 (DeepSeek). |
| T40 | HUMAN | Uji coba awal ke LLM | FY, — | todo | |
| T41 | AGENT+REVIEW | 12 kasus pertama | FY, T01 | review | `data/test_cases/{chat_basic,event_handling,trigger_choice}.jsonl` (4 kasus/kategori) + `data/reference/<id>.js`. `sources` diisi otomatis dari `source/3` KB oleh `scripts/check_cases.py --fill`; skrip juga memeriksa referensi (node --check, 0 UNSUPPORTED, task_correct). `src/kbs/apis.py`: notasi + pencocokan (dipakai T60). **Perlu:** `reviewed_by` diisi anggota (masih kosong). |
| T42 | AGENT+REVIEW | 20 kasus sisanya | FY, T41 sudah di-review | review | 32 kasus (8 kategori × 4) + 32 solusi referensi. `scripts/check_cases.py`: 0 error; referensi: 154 VERIFIED, 3 UNRESOLVED (`join`/`toFixed`/`size` pada nilai JS/Java, owner `?`), **0 UNSUPPORTED**. Dikerjakan sebelum T41 di-review (mode otomatis); `reviewed_by` semua kasus masih kosong. |
| T43 | AGENT+REVIEW | Kode jebakan untuk menguji verifier | FY + AD, T42 | review | 16 file `data/negative/<id>.js` + `labels.jsonl` (68 label: 47 valid, 19 invalid, 2 ignore). Cakupan aturan: R2 kelas/metode/trigger, R3, R4, R5, R6, R6', R7. Hasil awal verifier: 18/19 invalid jadi UNSUPPORTED, 0 false positive pada label valid. **Label ditulis agen, bukan manusia:** perlu diperiksa FY + AD sebelum dipakai sebagai gold. |
| T50 | AGENT+APPROVAL | Pilot | MH, G2 | todo | |
| T51 | AGENT+APPROVAL | Run penuh | MH, T50 | todo | |
| T52 | HUMAN | Anotasi manual | FY koordinator, semua, T51 | todo | |
| T60 | AGENT | `eval/evaluate.py` | FY, mulai dari data palsu sejak pekan 14 | done | Semua metrik bagian 9 kecuali gold T52 (format anotasi belum ada): `results/metrics.json`, `tables/*.csv` (5), `figures/*.png` (2). `tests/test_evaluate.py`: 3 file hasil palsu dengan nilai dihitung manual. Uji ujung ke ujung (MockBackend, 32 kasus): gold T43 precision 1.0 / recall 18/19; 0 UNSUPPORTED pada 32 referensi. |
| T61 | AGENT+REVIEW | Analisis kegagalan | FY + semua, T60 | todo | |
| T62 | HUMAN | Penilaian validitas penjelasan | FY + AD, T51 | todo | |
| T70 | HUMAN | Laporan 7 bab | FY editor; bab dibagi, bagian 12 | todo | |
| T71 | HUMAN | Slide + demo | semua; skrip demo di bagian 13 | todo | |
| T72 | AGENT | README final | MH | todo | |

## Gerbang

| Gerbang | Syarat | Status |
|---|---|---|
| G1 | Satu kasus berjalan ujung ke ujung dengan `MockBackend` | done (`tests/test_pipeline.py::test_g1_all_configs_success`, kasus contoh CONTRACTS `event-02`) |
| G2 | Pilot 3 kasus × 3 konfigurasi dengan LLM asli | todo |
| G3 | 288 file hasil lengkap | todo |
| G4 | Tabel & grafik final, draft laporan | todo |

## Pertanyaan terbuka untuk tim

- T12: `callback_arg` memakai indeks 0-based atau `last` (contoh kontrak hanya menunjukkan `last`). Perlu disetujui bila format ini dianggap perubahan kontrak.
- T12: tipe `'ChatTrigger.Event'` (kelas bersarang, bukan `class/1`) dipakai untuk argumen event `chat`/`actionbar`; T11 perlu `extends('ChatTrigger.Event','CancellableEvent')` dan `message`, dan validator T14 jangan menandainya sebagai tipe tak dikenal.
- T12: `callback_arg` bersumber dari pemanggil `triggerAll`, bukan KDoc, karena KDoc `Register.kt` tidak sesuai kode (mis. `guirender`). Argumen yang tipenya tidak pasti sengaja tidak ditulis (daftar di `kb/README.md`).
- T11: asumsi semantik Rhino belum dicek ke source fork `ChatTriggers/rhino@7c7c509668` (tidak ada di
  `vendor/`): (a) `object` yang diekspos lewat `Packages[...]` hanya memperlihatkan member static; (b) parameter
  default tanpa `@JvmOverloads` tidak opsional dari JS; (c) getter tanpa argumen `getX`/`isX` (termasuk static)
  menghasilkan akses properti `x`; (d) kelas bersarang bisa diakses sebagai `Luar.Dalam`. Jika salah satunya
  keliru, aturan pemetaan di `extract_methods.py` diubah dan berkas di-generate ulang.
- T11: akses properti `x` dicatat sebagai `method(C, x, 0, 0)` (sesuai rencana proyek, T11), jadi `obj.x()` ikut
  `VERIFIED`. Perlu disepakati dengan T30 bahwa extractor membedakan akses properti dan pemanggilan.
- T11: member `java.lang.Object` (`toString`, `equals`, `hashCode`, `getClass`, ...) tidak ada di source CTJS,
  jadi tidak dicatat. Dengan `complete_owner`, R6 akan memberi `UNSUPPORTED` pada `item.toString()`. Usul: R6
  (T20) mengecualikan daftar tetap member `Object`. Ini mengubah aturan bagian 6, jadi perlu persetujuan.
- T11: vararg ditulis `Max = inf` (atom). R3 (T20) perlu menangani `inf`. Kontrak belum menyebut nilai ini.
- T11: owner yang bukan `class/1` (kelas trigger, `CTWrapper`, `'Luar.Dalam'`) punya `method/4`/`extends/2`.
  Validator T14 ("`extends/2` menunjuk kelas yang ada") perlu menganggap owner yang punya fakta sebagai kelas yang ada.
- T11: kontrak tidak membedakan member static dan instance (`Item.getName()` vs `item.getName()` sama-sama
  owner `Item`). Konstruktor `new X(...)` juga tidak punya fakta.
- T11: (selesai di T14) `examples.pl` yang menduplikasi fakta sudah dihapus.
- T11 (DoD, untuk anggota lain): cocokkan 10 fakta ini ke source. `method('Player', setHeldItemIndex, 1, 1)`
  Player.kt:283; `method('World', hasPlayer, 1, 1)` World.kt:176; `method('Trigger', compareTo, 1, 1)`
  Trigger.kt:68; `method('PlayerMP', setNametagName, 1, 1)` PlayerMP.kt:42; `method('Player', getHeldItem, 0, 1)`
  Player.kt:273; `method('Renderer', drawCircle, 5, 5)` Renderer.kt:482; `method('Scoreboard', setLine, 2, 3)`
  Scoreboard.kt:118; `method('Renderer', drawString, 4, 6)` Renderer.kt:514; `method('ChatTrigger',
  setCriteria, 1, 1)` ChatTrigger.kt:76; `method('ChatLib', editChat, 1, inf)` ChatLib.kt:206.
  7 yang pertama dan 3 contoh di rencana proyek sudah dicek sekali; tetap perlu dicek anggota lain.
- T13: dua butir bertentangan dengan source sekarang, jadi tidak ditulis sebagai fakta:
  `CancellableEvent` "dihapus dari global" (baris 92), padahal sekarang di-`loadClass` lagi; dan
  `Renderer.color()` "diganti `getColor()`" (baris 180), padahal `color()` masih ada dengan arti baru.
- T13: pemilik `getDrawMode`/`setDrawMode`/`retainTransforms`/`enableAlpha`/`disableAlpha` (baris 188–191)
  tidak tegas (bagian "`Renderer`/`Tessellator`"), jadi dicatat pada `Renderer`. Pemakaian lewat `Tessellator`
  sudah tertangkap `removed_class('Tessellator', 'Renderer3d')`. Mohon dikonfirmasi.
- T13: pengganti `hasControlDown`/`hasAltDown`/`hasShiftDown` (baris 194) berasal dari `Screen` Minecraft,
  tidak ada di source CTJS. `Gui` tidak `complete_owner`, jadi pemakaiannya jatuh ke `UNRESOLVED`, bukan `UNSUPPORTED`.
- T13: `Config.modulesFolder` (baris 213) dicatat sebagai `removed_method('Config', modulesFolder, ...)`
  (akses properti, konvensi T11). Getter `getModulesFolder` tidak disebut di MIGRATION.md, jadi tidak ditulis.
- T13: butir dengan kata "semua"/"sejumlah" tanpa daftar nama (metode objek `skin` selain `getCape`, metode
  `Sound` di `World`, metode draw di `Gui`, kelas Trigger lama di global, nilai enum `BlockFace` lama) dilewati
  karena nama lamanya tidak bisa dipastikan dari source.
- T20: **test lama diubah**. `tests/test_skeleton.py::test_unknown_usage_falls_back_to_unresolved` memakai
  `class_ref('SomethingElse')` → `unresolved`, padahal R7 (rencana proyek bagian 6.1) mewajibkan `unsupported`. Contohnya
  diganti `call('SomethingElse', foo, 0)` agar maksud test (fallback R0) tetap teruji. Menurut aturan kerja,
  seharusnya ditandai `blocked`; diubah karena mode otomatis. Mohon dikonfirmasi.
- T20: `class_ref(N)` untuk `class/1`/`global/1` diberi `verified` dengan rule `R7` (reason `known_class` /
  `known_global`). Bagian 6.1 hanya menyebut sisi `unsupported` R7; tanpa ini referensi valid jatuh ke R0.
- T20: `call(O, ...)` dengan `O` global non-CTJS (`ArrayList`, `GL11`, `Java`) → `unresolved`, rule R0,
  reason `external_global`. Owner `'?'` → R0 `unknown_owner`. ArgCount `'?'` = tidak diketahui (tidak dicek R3).
- T20: R6' memakai id rule `R6'` (atom `'R6''`), sesuai tabel 6.1.
- T20: member `Object` (`toString`, dll.) belum dikecualikan dari R6. Rencana tanpa mengubah aturan: extractor
  (T30) tidak mengirim pemakaian member universal JVM/JS (setara `js_builtins`). Dicatat lagi di T30.
- T21: `chain` memakai `ApiUsage.owner` = nama trigger dan `member` = modifier (kontrak belum menyebut field mana).
- T21: `context_for` mencantumkan semua member owner (tanpa duplikat akses properti bean). Untuk kelas besar
  (mis. `Renderer`) teksnya panjang; nama yang dipilih per kasus menentukan ukuran konteks (T34).
- T30–T32: receiver yang jelas bukan objek CTJS (literal, builtin JS, objek Java, fungsi/kelas buatan
  pengguna) tidak menghasilkan usage; receiver tak diketahui → owner `?` (UNRESOLVED). Member universal
  (`toString`, `equals`, ...; `js_builtins.UNIVERSAL_MEMBERS`) tidak dicatat; ini juga menutup masalah R6 pada
  member `Object` tanpa mengubah aturan. `register`/`createCustomTrigger` tidak dicatat sebagai class_ref.
- T32: method CTJS yang mengembalikan tipe non-CTJS (mis. `String`) memberi `?` pada langkah berikutnya
  (`text.includes(...)` → UNRESOLVED). Sesuai spesifikasi, tapi menaikkan jumlah UNRESOLVED.
- T33: kunci cache memuat `tag` (`<case>/<config>/run<n>/attempt<k>`) agar run 1–3 dengan temperature 0 tetap
  dipanggil terpisah (kalau tidak, run 2–3 selalu = run 1 dan metrik konsistensi tidak bermakna). Run ulang
  eksperimen tetap membaca cache. `DEEPSEEK_BASE_URL` dan `LLM_MODEL` perlu dipastikan (T02).
- T34: tabel sinonim `src/kbs/context.py` (kata Indonesia → kelas/trigger) menentukan isi konteks
  `llm_context`/`llm_kbs`. Subjektif; perlu di-review sebelum T50, lalu dibekukan bersama prompt.
- T34: prompt perbaikan dikirim sebagai satu giliran: permintaan awal + kode sebelumnya + daftar masalah
  (format 10.3). Rencana proyek tidak menetapkan percakapan multi-giliran; ini lebih deterministik untuk cache.
- T34: `UNRESOLVED_API` hanya dihitung dari verdict `owner_incomplete`/`no_rule_applies`; owner `?`,
  `java_access`, dan global non-CTJS tidak dihitung (kalau dihitung, hampir semua kasus jadi `UNRESOLVED_API`).
- T34: `prompts/task.txt` (llm_only = permintaan apa adanya) dan `prompts/context_header.txt`
  (permintaan + blok konteks) ditambahkan; struktur repo 11 hanya menyebut system/context_header/repair.
- T41: `sources` berisi satu bukti per simbol (deklarasi pertama di KB; untuk simbol usang: baris MIGRATION.md).
  Contoh di CONTRACTS.md menulis `Register.kt:68` untuk `chat`; KB (dan source) menunjuk baris 69.
- T41: kasus `trigger_choice` memakai `interaction.getName() === "AttackBlock"` dsb. (PlayerInteraction.kt:5-11).
  Perlu dicek apakah perbandingan nama ini cara yang lazim, atau `PlayerInteraction.AttackBlock` lebih tepat.
- T41: `chat-03` tidak punya `forbidden_apis` (jebakannya jumlah argumen `clearChat`, R3, tidak terwakili notasi).
- T42: `Renderer3d.drawString` sengaja tidak dipakai (Renderer3d.kt:216 berkomentar "TODO: this method is broke");
  kasus 3D memakai `Renderer3d.drawLine`. `negative-01`/`negative-04` memakai API karangan (`playerDeath`,
  `Player.getHealth`) yang memang tidak ada di KB; `forbidden_apis`-nya tidak punya source (INFO di check_cases).
- T42: `World.getAllPlayers()` mengembalikan List Java; `.size()` dipakai di referensi (bukan `.length`). Belum
  dipastikan perilaku Rhino untuk `.length` pada List; perlu dicek jika LLM memakai `.length`.
- T43: label `ignore` ditambahkan untuk usage dengan owner `?` yang bukan simbol CTJS (mis. `String.includes`);
  dikecualikan dari presisi/recall. Format `labels.jsonl` belum ditetapkan di CONTRACTS.
- T43: `chat-03`, `render-01` (jebakan R3) dan `text-01` (metode karangan pada owner tidak lengkap) tidak
  memakai `forbidden_apis`, jadi tetap `task_correct`. DoD T43 menyebut "memakai API terlarang"; tiga file
  ini menyimpang demi cakupan R3/R6'. `event-02` mendapat tambahan `forbidden_apis: EventLib`.
- T60: "simbol CTJS" = verdict selain reason `java_access`, `unknown_owner`, `external_global`. Task accuracy
  menganggap kode gagal sintaks salah. McNemar exact (binomial), bukan pendekatan chi-square; bootstrap seed 20251.
- T60: presisi/recall T52 belum dihitung karena format `data/annotations/sample.jsonl` belum ditetapkan;
  usul: format sama dengan `data/negative/labels.jsonl` + `config`/`run`.
- Lingkungan: `swipl` 11.1.1 sudah terpasang; `kb/rules.pl` + semua `kb/facts/*.pl` termuat tanpa error (`examples.pl` dihapus di T14). `pyswip` terpasang dan bisa query (Python 3.14). `scripts/fetch_ctjs.sh` memakai `python3` yang tidak ada di Windows ini (diganti `python` secara manual).
- Batasan `SUCCESS` & `unknown_owner`: status `SUCCESS` dengan usage `unknown_owner` (`owner '?'`, R0) berarti **unproven** (tidak terbukti salah secara statis), bukan terbukti valid; pemanggilan pada argumen/variabel bertipe tak diketahui tidak menggagalkan kode.
- Batasan semantik `event-02` (`ChatLib.say`): di pengujian in-game (`docs/INGAME.md`), keluaran `pilot3` `event-02` yang memakai `ChatLib.say(event.message)` di dalam trigger `chat` memutus pemain (`Illegal characters in chat`); ini adalah bug semantik/perilaku runtime, bukan kesalahan API, dan berada di luar cakupan verifikasi statis KB.
- Tanda tangan parameter di konteks (`kb/signatures.json`): data nama/tipe parameter hanya dipakai oleh `KnowledgeBase.context_for` untuk prompt; `kb/rules.pl` dan putusan verifier tidak memakainya. Memakai tanda tangan ini di aturan (mis. pengecekan tipe argumen R3) memerlukan kesepakatan tim terlebih dahulu.
