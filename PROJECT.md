# PROJECT.md: Rencana Eksekusi KBS-CTJS

Dokumen ini adalah rencana kerja lengkap dari kerangka repo sampai pengumpulan. Setiap tugas
punya ID, pemilik, file, langkah, ketergantungan, dan kriteria selesai. Format data ada di
`docs/CONTRACTS.md`; dokumen ini merujuk ke sana dan tidak mengulangnya.

Jika ada yang bertentangan: instruksi FP dosen > `docs/CONTRACTS.md` > dokumen ini > proposal.

---

## 0. Eksekusi

Dokumen ini dieksekusi tugas demi tugas. Status tugas dicatat di `docs/PROGRESS.md`.

### Label tugas
| Label | Arti |
|---|---|
| `AGENT` | Agen mengerjakan sampai DoD terpenuhi, lalu commit lokal |
| `AGENT+REVIEW` | Agen mengerjakan, lalu berhenti dan menulis ringkasan untuk di-review manusia; tugas belum `done` sebelum di-review |
| `AGENT+APPROVAL` | Memanggil API LLM berbayar: agen menyiapkan, menunjukkan estimasi jumlah panggilan, dan menunggu persetujuan eksplisit sebelum menjalankan |
| `HUMAN` | Dikerjakan anggota tim. Agen boleh menyiapkan bahan (draf, template, skrip), tetapi tidak menandai selesai |

### Urutan eksekusi agen
Kerjakan sesuai urutan ini; jangan mulai tugas yang dependensinya belum `done`.
Pengecualian: dependensi ke T01 dan T02 (tugas `HUMAN`) dianggap terpenuhi bagi agen. Pakai
`docs/CONTRACTS.md` dan kategori di bagian 8 apa adanya, dan pakai `MockBackend` sampai T02 selesai.
Jika hasil T01 nanti mengubah kontrak, perubahannya dikerjakan sebagai tugas tersendiri.

1. T10 → T12 → T11 → T13 → T14 (KB; T13 dan T11 berhenti untuk review)
2. T20 → T22 → T21 (aturan; bisa memakai fakta dari langkah 1 yang sudah ada)
3. T30 → T31 → T32 (extractor)
4. T33 → T34 dengan `MockBackend` → gerbang G1
5. T41 → T42 → T43 (kasus uji; berhenti untuk review setelah 12 kasus pertama)
6. T60 dengan data hasil palsu
7. T50 → T51 (butuh `DEEPSEEK_API_KEY` dan persetujuan) → G2/G3
8. T60 pada data asli → T61 → T72

### Prompt untuk memulai satu sesi
```
Baca PROJECT.md, docs/CONTRACTS.md, dan docs/PROGRESS.md.
Kerjakan tugas <ID> sesuai PROJECT.md sampai DoD terpenuhi.
Update docs/PROGRESS.md, jalankan pytest, lalu commit lokal.
```
Atau, untuk melanjutkan otomatis: `Kerjakan tugas berikutnya yang belum done di docs/PROGRESS.md.`

### Batas kerja agen
- Satu tugas per sesi, kecuali tugas kecil yang berurutan (mis. T30→T31).
- Jika DoD tidak bisa dipenuhi (fakta tidak ditemukan di source, test gagal karena desain kontrak),
  tandai `blocked` di PROGRESS.md dengan alasannya dan berhenti. Jangan mengakali test atau kontrak.
- Mengubah `docs/CONTRACTS.md` atau daftar aturan di bagian 6 butuh persetujuan manusia.

---

## 1. Ringkasan proyek

**Masalah.** LLM yang menulis kode untuk library yang API-nya baru berubah besar sering memakai
API lama atau mengarang API baru, karena data latihnya didominasi versi lama.

**Studi kasus.** ChatTriggers (CTJS) 3.x, framework scripting JavaScript untuk Minecraft yang
baru di-rewrite dari 2.x. Perubahannya terdokumentasi resmi di `docs/MIGRATION.md`.

**Solusi.** Knowledge base API CTJS 3.x yang diambil dari source code, dan rule engine
SWI-Prolog yang memeriksa setiap pemakaian API di kode buatan LLM. Putusannya:
`VERIFIED`, `UNSUPPORTED` (dengan alasan + pengganti), atau `UNRESOLVED` (di luar KB),
selalu dengan jejak aturan dan sumber (file + baris).

**Klaim yang diuji.** Verifikasi berbasis aturan menurunkan pemakaian API tidak valid
dibanding (1) LLM saja dan (2) LLM yang diberi konteks fakta yang sama tanpa verifikasi.

**Kesesuaian dengan instruksi FP (Opsi B).**

| Tahap instruksi | Di proyek ini |
|---|---|
| Identify | Halusinasi API pada library yang baru berubah versi |
| Benchmark | Konfigurasi `llm_only` pada 32 kasus uji dengan ground truth |
| Mitigate | KB Prolog + aturan R0–R7 + loop perbaikan |
| Evaluate | 3 konfigurasi, 3 ulangan, metrik di bagian 9 |

---

## 2. Ruang lingkup

### Termasuk
- Sumber: `Synnerz/ctjs` commit `0bbc75e` (9 Agustus 2026, "build: finish 26.2 port"), sudah diverifikasi.
- API yang terekspos ke JavaScript modul: global dan kelas di `moduleProvidedLibs.js`,
  metode publiknya, trigger di `engine/Register.kt`, modifier trigger.
- Perubahan 2.x → 3.x dari `docs/MIGRATION.md` bagian *Breaking Changes*.
- Analisis kode JS level 1–3 (bagian 7).
- 32 kasus uji, 3 konfigurasi, 3 ulangan per kasus.

### Tidak termasuk
- Menjalankan modul di Minecraft (harness runtime).
- Scraping Javadocs 2.2.0.
- Retrieval vektor / embedding. Konteks diambil lewat lookup nama ke KB.
- Verifikasi akses Java native (`Java.type`, paket `net.minecraft...`) dan Mixin → selalu `UNRESOLVED`.
- Kebenaran logika program (apakah fitur sesuai permintaan). Yang diperiksa hanya pemakaian API.

### Definisi "API CTJS" untuk metrik
Sebuah simbol dihitung sebagai pemakaian API CTJS jika ia (a) identifier global yang tidak
dideklarasikan di kode dan bukan builtin JavaScript, (b) member dari simbol (a), (c) nama trigger
di `register()`, atau (d) modifier pada hasil `register()`. Builtin JS (`Math`, `JSON`, `Array`,
`Date`, `Object`, `String`, `Number`, `Promise`, `parseInt`, dll.) tidak dihitung.

---

## 3. Tim dan peran

| ID | Anggota | Peran | Folder utama |
|---|---|---|---|
| MK | Mikail Ibrahim Hakim | Knowledge base | `kb/facts/`, `scripts/` |
| AD | Adriel Mahira Dharma | Aturan & jembatan Prolog | `kb/rules.pl`, `src/kbs/kb.py` |
| MH | Mahirah Yasmin Aulia Mawahib | Extractor, LLM, pipeline | `src/kbs/extractor.py`, `llm.py`, `pipeline.py` |
| FY | Fayza Lathifah Humam | Kasus uji, evaluasi, laporan | `data/test_cases/`, `eval/`, `report/` |

Aturan kerja:
- Satu branch per tugas (`t12-extractor-level1`), merge ke `main` lewat PR yang di-review satu anggota lain.
- `pytest` harus lulus sebelum merge.
- Setiap fakta KB dan setiap kasus uji wajib punya sumber file + baris.
- Mengubah `docs/CONTRACTS.md` hanya lewat PR yang disetujui minimal 3 anggota.

---

## 4. Timeline

| Pekan | Fokus | Gerbang (harus benar sebelum lanjut) |
|---|---|---|
| 14a (hari 1–3) | Kontrak disepakati, KB inti, aturan R2/R4, extractor level 1, 12 kasus pertama | G1: satu kasus berjalan ujung ke ujung dengan `MockBackend` |
| 14b (hari 4–7) | KB lengkap untuk kasus uji, R0–R7, extractor level 2–3, backend DeepSeek, 32 kasus | G2: pilot 3 kasus × 3 konfigurasi dengan LLM asli |
| 15 | Eksperimen penuh, anotasi manual sampel | G3: semua file `results/` lengkap (32 × 3 × 3 = 288 run) |
| 16 | Metrik, analisis kegagalan, draft laporan | G4: tabel & grafik final, draft bab 1–7 |
| 17 | Finalisasi laporan, slide, demo, README | Pengumpulan |

Jika G2 terlambat lebih dari 2 hari: kurangi ulangan menjadi 2, bukan mengurangi kasus uji.

---

## 5. Tugas per tahap

Format: **ID — judul** (pemilik, bergantung pada). Lalu langkah dan kriteria selesai (DoD).

### Tahap 0: Persiapan (semua, pekan 14 hari 1)

**T00 [HUMAN] — Push repo dan setup lokal** (FY)
- Push ke GitHub, undang semua anggota.
- Setiap anggota: `pip install -r requirements.txt`, pasang SWI-Prolog 9+ dan Node 18+,
  `bash scripts/fetch_ctjs.sh`, `pytest`.
- DoD: keempat anggota melaporkan `pytest` lulus di mesin masing-masing.

**T01 [HUMAN] — Rapat kontrak** (semua)
- Baca `docs/CONTRACTS.md` dan bagian 6–8 dokumen ini. Sepakati atau ubah.
- Putuskan 8 kategori kasus uji (usulan di bagian 8).
- Tanyakan apakah `knowledge-index.json` dari Phase 1 masih tersedia; jika ya, MK memakainya sebagai sumber ekspor (tetap dicek ke source).
- DoD: `CONTRACTS.md` di-merge dalam bentuk final; catatan rapat di `docs/meetings/`.

**T02 [HUMAN] — Konfirmasi model LLM** (MH)
- Pastikan nama model DeepSeek yang tepat dan biayanya. Isi `LLM_MODEL` di `config.py`.
- Hitung estimasi biaya: 288 run + perbaikan (maks. 2 × 96 run `llm_kbs`) ≈ 480 panggilan.
- DoD: `config.py` terisi, estimasi biaya dicatat di README.

### Tahap 1: Knowledge base (MK, pekan 14)

**T10 [AGENT] — Daftar global dan kelas terekspos** (MK, T01)
- Sumber: `src/main/resources/assets/ctjs/js/moduleProvidedLibs.js`.
  - `loadClass("pkg.Nama")` → `class('Nama')`; `loadClass("pkg.X", "Alias")` → `class('Alias')`.
  - `global.nama = ...` → `global(nama)` (mis. `register`, `cancel`, `createCustomTrigger`, `setTimeout`, `print`).
  - Abaikan kelas non-CTJS (`java.util.*`, `org.lwjgl.*`): catat sebagai `global('GL11')` dll. agar tidak dianggap karangan, tapi tidak dicek member-nya.
- Tulis skrip `scripts/extract_globals.py` (parse dengan regex), keluaran `kb/facts/globals.pl`.
- DoD: setiap `class/1` dan `global/1` punya `source/3` dengan nomor baris; jumlahnya dicatat di `kb/README.md`.

**T11 [AGENT+REVIEW] — Metode, argumen, pewarisan, tipe kembalian** (MK, T10)
- Sumber: `src/main/kotlin/com/chattriggers/ctjs/api/**`.
- Untuk setiap kelas yang **dipakai di kasus uji** (minimum), ekstrak:
  - `method(C, M, Min, Max)`: `Min` = parameter tanpa default; `Max` = semua parameter (vararg → `inf`).
    Perhatikan `@JvmOverloads` dan parameter default (contoh: `Renderer.drawString` 4–6).
  - `extends(C, Parent)` dari deklarasi kelas Kotlin.
  - `returns(C, M, T)` jika tipe kembalian adalah kelas CTJS (dibutuhkan level 3).
  - Properti Kotlin `val x` → metode JS `getX` (aturan getter Rhino) dan juga akses properti `x`; catat keduanya.
- Boleh memakai tree-sitter-kotlin atau ekspor dari `knowledge-index.json` Phase 1; hasil tetap dicek manual untuk kelas yang dipakai kasus uji.
- Tandai `complete_owner(C)` **hanya** untuk kelas yang semua member publiknya sudah diekstrak dan dicek.
- DoD: `kb/facts/methods.pl`; 10 metode acak dicocokkan manual ke source oleh anggota lain.

**T12 [AGENT] — Trigger dan argumen callback** (MK, T10)
- Sumber: `engine/Register.kt`. Setiap `fun registerXxx` → `trigger(xxx_lowercase, KelasTrigger)`.
  Kelas trigger dari baris `return XxxTrigger(...)`.
- Argumen callback dari KDoc "Passes through ..." → `callback_arg(T, Index, Name, Type)`.
- Modifier dari KDoc "Available modifications" → pastikan method-nya ada di kelas trigger (`method/4`).
- DoD: `kb/facts/triggers.pl`; jumlah trigger dicatat (proposal menyebut 38 bawaan).

**T13 [AGENT+REVIEW] — Anotasi MIGRATION.md** (MK koordinator; butir dibagi 4 orang, T01)
- Sumber: `docs/MIGRATION.md` bagian *Breaking Changes* (mulai baris 50).
- Setiap butir yang menyebut API dihapus/berganti nama → `removed_class/2`, `removed_method/3`, atau `removed_trigger/2` dengan `source/3`.
- Butir yang tidak bisa dijadikan fakta (mis. perubahan perilaku) dicatat di `kb/migration_skipped.md` beserta alasannya.
- Pengganti berantai (A → B, B → C) cukup ditulis per langkah; aturan R2 yang menelusuri.
- DoD: `kb/facts/migration.pl`; semua butir *Breaking Changes* tercatat sebagai fakta atau di daftar skip.

**T14 [AGENT] — Validator KB** (MK, T10–T13)
- `scripts/validate_kb.py` atau goal Prolog yang memeriksa: setiap fakta punya `source/3`;
  tidak ada `removed_class(C, _)` sekaligus `class(C)`; setiap `extends/2` menunjuk kelas yang ada;
  setiap `trigger/2` menunjuk kelas trigger yang ada.
- DoD: dijalankan di `pytest`; nol pelanggaran.

### Tahap 2: Aturan (AD, pekan 14)

**T20 [AGENT] — Implementasi aturan R0–R7** (AD, T01; fakta contoh cukup untuk mulai)
- Spesifikasi di bagian 6. Satu predikat `verdict/6` sebagai antarmuka.
- Urutan evaluasi: R0 (java) → R2 (dihapus) → R7 (global tak dikenal) → R4/R5 (trigger) → R1/R3 (member + argumen) → R6 (member tak dikenal) → fallback R0.
- DoD: setiap aturan punya minimal 2 test positif dan 1 test negatif di `tests/test_rules.py`
  (memakai fakta di `tests/fixtures/*.pl`, bukan KB asli, agar test stabil).

**T21 [AGENT] — Jembatan Python** (AD, T20)
- `kb.py`: `KnowledgeBase.check(usage)` → bangun term Prolog dari `ApiUsage`, panggil `verdict/6`,
  ambil `source/3` untuk setiap bukti, kembalikan `Verdict`.
- `assert_custom_triggers(names)` / `retract_custom_triggers()` untuk trigger custom per kode.
- `context_for(names)`: kembalikan fakta relevan sebagai teks (format di bagian 10.2).
- Pilih `pyswip`; jika bermasalah di Windows, fallback ke subprocess `swipl` dengan keluaran JSON.
- DoD: `tests/test_kb.py` memanggil KB asli untuk 5 contoh di bagian 6.2 dan hasilnya sesuai.

**T22 [AGENT] — Final replacement & jenis halusinasi** (AD, T20)
- `final_replacement/3` menelusuri rantai pengganti (dengan pengaman siklus).
- `hallucination_type(Usage, outdated | invented)`: `outdated` jika ada fakta `removed_*`, selain itu `invented`.
- DoD: test untuk rantai 2 langkah dan siklus.

### Tahap 3: Extractor dan pipeline (MH, pekan 14)

**T30 [AGENT] — Extractor level 1** (MH, T01)
- Parser: `tree-sitter-javascript`.
- Keluarkan `ApiUsage` untuk:
  - `register("nama", fn)` → `trigger` (nama di-lowercase).
  - `createCustomTrigger("nama")` → catat nama untuk `assert_custom_triggers`.
  - Identifier yang tidak dideklarasikan di kode (bukan `const/let/var/function/param`) dan bukan builtin JS → `class_ref`.
  - `Java.type(...)`, `Packages.*`, `net.*`, `java.*`, `com.*` → `java_access`.
- DoD: `tests/test_extractor.py` dengan 10 potongan kode, termasuk ketiga contoh jebakan di bagian 6.2.

**T31 [AGENT] — Extractor level 2** (MH, T30)
- `Owner.method(a, b)` dengan `Owner` = `class_ref` → `call(Owner, method, 2)`.
- Akses properti tanpa panggilan `Owner.prop` → `call(Owner, prop, none)` (aturan R3 dilewati).
- `register("x", fn).setFoo(...)` → `chain(x, setFoo)`, termasuk rantai beberapa modifier.
- Alias sederhana: `const R = Renderer; R.drawString(...)` → owner `Renderer`.
- Nomor baris disimpan di setiap usage.

**T32 [AGENT] — Extractor level 3** (MH, T31, T21)
- Tabel tipe variabel lokal (satu scope fungsi, tanpa analisis aliran):
  - Parameter callback `register("chat", (msg, event) => ...)`: tipe dari `callback_arg` (lewat `kb.py`).
  - `const x = Owner.method(...)`: tipe dari `returns(Owner, method, T)`.
  - Rantai `A.b().c()`: tipe tiap langkah dari `returns/3`.
- Variabel yang di-assign ulang, dilempar ke fungsi lain, atau tipenya tidak diketahui → usage tetap dicatat dengan owner `?` sehingga hasilnya `UNRESOLVED`.
- DoD: test untuk contoh `entity.getPos()` lewat pewarisan (bagian 6.2 contoh 2).

**T33 [AGENT] — Backend LLM** (MH, T02)
- `DeepSeekBackend` di `llm.py` memakai klien `openai` dengan `base_url` DeepSeek; API key dari env `DEEPSEEK_API_KEY`.
- Simpan respons mentah ke file cache (`results/_cache/<hash>.json`) agar run ulang tidak memanggil API lagi.
- Ekstrak blok kode dari respons (blok ```js pertama; jika tidak ada, seluruh respons).
- DoD: satu panggilan nyata berhasil; panggilan kedua dengan input sama membaca cache.

**T34 [AGENT] — Pipeline tiga konfigurasi** (MH, T21, T30, T33)
- `run_case(case, config_name, run)` sesuai docstring dan bagian 10.
- Setiap percobaan (attempt) menyimpan: kode, hasil `node --check`, semua verdict.
- `final_status`:
  - `SUCCESS`: sintaks OK, tidak ada `UNSUPPORTED`.
  - `UNRESOLVED_API`: sintaks OK, tidak ada `UNSUPPORTED`, tetapi ada `UNRESOLVED` pada simbol CTJS (bukan `java_access`).
    (Catatan: tetap dihitung sebagai keluaran; status ini hanya informasi.)
  - `VALIDATION_FAILED`: ada `UNSUPPORTED` atau sintaks gagal pada konfigurasi tanpa perbaikan.
  - `MAX_REPAIRS_EXCEEDED`: `llm_kbs` masih gagal setelah `MAX_REPAIRS` perbaikan.
- Pada `llm_only` dan `llm_context`, verifier tetap dijalankan **hanya untuk penilaian**, hasilnya tidak dikirim ke LLM.
- CLI: `python -m kbs.run --config llm_kbs --cases data/test_cases --runs 3`.
- DoD: G1 (dengan `MockBackend`) dan G2 (dengan DeepSeek).

### Tahap 4: Kasus uji (FY, pekan 14)

**T40 [HUMAN] — Uji coba awal ke LLM** (FY, —)
- Kirim 5 permintaan sederhana ke DeepSeek/ChatGPT tanpa konteks; simpan kode di `docs/pilot/`.
- Tandai setiap API salah dan cocokkan dengan MIGRATION.md / source.
- DoD: `docs/pilot/README.md` berisi tabel kesalahan; dipakai untuk bab 1 dan slide.

**T41 [AGENT+REVIEW] — 12 kasus pertama** (FY, T01)
- 3 kategori × 4 kasus (bagian 8), format `CONTRACTS.md` bagian 3.
- Untuk setiap `required_apis` dan `forbidden_apis`, buka source dan isi `sources`.
- Tulis juga satu **solusi referensi** per kasus di `data/reference/<id>.js` (kode valid yang memenuhi permintaan). Solusi ini membuktikan kasus bisa dikerjakan dan dipakai menguji false positive verifier.
- DoD: di-review satu anggota (`reviewed_by` terisi).

**T42 [AGENT+REVIEW] — 20 kasus sisanya** (FY, T41 sudah di-review)
- DoD: 32 kasus, 32 solusi referensi; semua solusi referensi mendapat 0 `UNSUPPORTED` dari verifier (jika tidak, salah satu dari kasus/KB/aturan diperbaiki dan dicatat).

**T43 [AGENT+REVIEW] — Kode jebakan untuk menguji verifier** (FY + AD, T42)
- Untuk 16 kasus, tulis versi salah dari solusi referensi (`data/negative/<id>.js`) yang memakai API terlarang.
- Ini jadi data gold untuk presisi/recall verifier yang **tidak bergantung pada keluaran LLM**.
- DoD: 16 file + label manual setiap pemakaian API (`data/negative/labels.jsonl`).

### Tahap 5: Eksperimen (MH + FY, pekan 15)

**T50 [AGENT+APPROVAL] — Pilot** (MH, G2)
- 3 kasus × 3 konfigurasi × 1 run. Periksa manual semua keluaran.
- DoD: tidak ada error pipeline; prompt dibekukan (commit hash dicatat di `results/RUN.md`).

**T51 [AGENT+APPROVAL] — Run penuh** (MH, T50)
- 32 × 3 × 3 = 288 run. Catat tanggal, commit repo, model, biaya di `results/RUN.md`.
- DoD: 288 file hasil, tidak ada yang hilang (dicek skrip).

**T52 [HUMAN] — Anotasi manual** (FY koordinator, semua, T51)
- Ambil sampel 30 kode akhir (10 per konfigurasi, acak dengan seed tetap).
- Setiap pemakaian API CTJS dilabel manual valid/invalid oleh 2 anggota secara terpisah, lalu disepakati.
- Ini gold label untuk presisi/recall verifier pada keluaran LLM nyata.
- DoD: `data/annotations/sample.jsonl`; kesepakatan antar-anotator (persentase setuju) dicatat.

### Tahap 6: Evaluasi (FY, pekan 15–16)

**T60 [AGENT] — `eval/evaluate.py`** (FY, mulai dari data palsu sejak pekan 14)
- Menghitung semua metrik di bagian 9 dari `results/` + `data/`.
- Keluaran: `results/metrics.json`, `results/tables/*.csv`, `results/figures/*.png`.
- DoD: test dengan 3 file hasil palsu yang hasilnya dihitung manual.

**T61 [AGENT+REVIEW] — Analisis kegagalan** (FY + semua, T60)
- Untuk setiap kasus gagal di `llm_kbs`, klasifikasikan ke salah satu: `kb_gap` (fakta kurang),
  `rule_error`, `extractor_miss`, `llm_ignored_feedback`, `unresolvable` (di luar cakupan).
- DoD: `results/failures.md` dengan contoh konkret per kelas.

**T62 [HUMAN] — Penilaian validitas penjelasan** (FY + AD, T51)
- Rubrik di bagian 9. Dua penilai untuk 40 verdict `UNSUPPORTED` acak.
- DoD: skor rata-rata dan kesepakatan penilai.

### Tahap 7: Laporan dan presentasi (semua, pekan 16–17)

**T70 [HUMAN] — Laporan 7 bab** (FY editor; bab dibagi, bagian 12)
**T71 [HUMAN] — Slide + demo** (semua; skrip demo di bagian 13)
**T72 [AGENT] — README final** (MH): cara reproduksi dari nol sampai tabel metrik.
- DoD akhir proyek: bagian 14.

---

## 6. Spesifikasi aturan

### 6.1 Daftar aturan

Antarmuka: `verdict(+Usage, -Status, -Reason, -Replacement, -Rule, -Evidence)`.

| Aturan | Kondisi | Putusan | Bukti |
|---|---|---|---|
| R0 | `java_access(_)`, atau owner tidak diketahui (`?`), atau tidak ada aturan lain yang berlaku | `unresolved` | kosong |
| R1 | Member `M` ada di `C` atau di superkelas `C` (lewat `extends/2`, berapa pun tingkatnya) | `verified` | rantai `extends` + `method` |
| R2 | Ada `removed_class`, `removed_method`, atau `removed_trigger` untuk simbol itu | `unsupported`, `Replacement` = pengganti akhir | fakta `removed_*` |
| R3 | Member ditemukan (R1) tetapi jumlah argumen di luar `[Min, Max]` | `unsupported`, `Reason` = `arg_count(Min-Max)` | fakta `method` |
| R4 | `trigger(T)`: `T` ada di `trigger/2` atau `custom_trigger/1` → `verified`; selain itu → `unsupported` | lihat kiri | `trigger/2`, atau bukti closed-world: `Register.kt` baris 28–37 (nama trigger di-lowercase, dicari di daftar bawaan dan custom, selain itu `NoSuchMethodException`) |
| R5 | `chain(T, M)`: `M` adalah member kelas trigger `T` (via R1) → `verified`; selain itu → `unsupported` | lihat kiri | `trigger/2` + `method` |
| R6 | Member tidak ditemukan dan `complete_owner(C)` berlaku (juga untuk semua superkelas) | `unsupported`, `Reason` = `unknown_member` | `complete_owner` |
| R6' | Member tidak ditemukan dan owner tidak lengkap | `unresolved` | kosong |
| R7 | `class_ref(N)`: `N` bukan `class/1`, bukan `global/1`, bukan `removed_class` | `unsupported`, `Reason` = `unknown_global` | bukti closed-world: daftar global di `moduleProvidedLibs.js` |

**Mengapa closed-world di R4, R6, R7 sah.** Ketiadaan fakta biasanya hanya berarti `UNRESOLVED`
(KB bisa belum lengkap). Namun untuk trigger, source sendiri menunjukkan bahwa nama di luar daftar
akan dilempar sebagai error (`Register.kt` 28–37); untuk global, `moduleProvidedLibs.js` adalah
satu-satunya tempat global didefinisikan; untuk member, `complete_owner` hanya ditandai setelah
pemeriksaan manual. Inilah perbedaan "tidak memenuhi syarat" dan "data belum tersedia" yang
diminta instruksi FP.

### 6.2 Contoh skenario inferensi (dipakai sebagai test dan demo)

1. `Tessellator.drawString(...)` → R2: `removed_class('Tessellator', 'Renderer3d')`, sumber `MIGRATION.md:179`. `UNSUPPORTED`, pengganti `Renderer3d`.
2. Variabel bertipe `LivingEntity` (tipe diketahui dari `returns/3`, level 3) memanggil `getPos()` → R1: `LivingEntity` tidak mendeklarasikan `getPos`, tetapi `extends('LivingEntity', 'Entity')` (`LivingEntity.kt:11`) dan `method('Entity', getPos, 0, 0)` (`Entity.kt:26`). `VERIFIED` dengan rantai 2 fakta.
3. `register("blockBreak", ...)` → di-lowercase `blockbreak` → R2: `removed_trigger(blockbreak, playerinteract)`, sumber `MIGRATION.md:74`. `UNSUPPORTED`, pengganti `playerInteract`.
4. `Renderer.drawString("hi", 5, 5)` → R1 menemukan `method('Renderer', drawString, 4, 6)`, R3: 3 di luar `[4,6]`. `UNSUPPORTED`, sumber `Renderer.kt:514`.
5. `register("chat", fn).setDelay(20)` → R5: `setDelay` milik `StepTrigger` (`StepTrigger.kt:28`), bukan `ChatTrigger` atau superkelasnya. `UNSUPPORTED`. (Sebaliknya `setCriteria` valid: alias `setChatCriteria` di `ChatTrigger.kt:76`.)
6. `const Foo = Java.type("net.minecraft...")` → R0: `UNRESOLVED`, bukan kesalahan.
7. `PlayerUtils.getName()` → R7: `PlayerUtils` tidak ada di daftar global. `UNSUPPORTED`, jenis `invented`.

---

## 7. Spesifikasi extractor

| Level | Pola | Keluaran |
|---|---|---|
| 1 | `register("x", fn)` | `trigger(x)` |
| 1 | Identifier global tak terdeklarasi | `class_ref(N)` |
| 1 | `Java.type`, paket Java | `java_access(...)` |
| 2 | `N.m(args)` / `N.p` | `call(N, m, argc)` / `call(N, p, none)` |
| 2 | `register(...).m(...)` | `chain(x, m)` |
| 2 | `const A = N` | alias A → N |
| 3 | Parameter callback | tipe dari `callback_arg/4` |
| 3 | `const v = N.m()` dan rantai | tipe dari `returns/3` |
| — | Lainnya | owner `?` → `UNRESOLVED` |

Satu ekspresi menghasilkan semua usage yang relevan; mis. `Tessellator.drawString(...)` menghasilkan
`class_ref(Tessellator)` dan `call(Tessellator, drawString, n)`. Evaluator menghitung **simbol**,
bukan usage: kelas yang dihapus dihitung sekali per baris, member di atasnya tidak dihitung ganda.

Builtin JS yang dikecualikan disimpan di `src/kbs/js_builtins.py` (daftar dari ECMAScript globals + `console`).

---

## 8. Kasus uji

### 8.1 Kategori (8 × 4 = 32)

| # | Kategori | Contoh permintaan | Jebakan yang mungkin | Level dominan |
|---|---|---|---|---|
| 1 | `chat_basic` | "Kirim pesan berwarna ke chat" | `Message` dihapus → `TextComponent` | 1–2 |
| 2 | `event_handling` | "Cetak isi pesan setiap chat masuk" | `ChatLib.getChatMessage()` dihapus | 1–2 |
| 3 | `trigger_choice` | "Lakukan X saat pemain memukul blok" | `blockBreak`/`hitBlock` → `playerInteract` | 1 |
| 4 | `rendering` | "Tampilkan teks di layar" | `drawString` butuh `ctx`; `Tessellator` → `Renderer3d` | 2–3 |
| 5 | `player_entity` | "Tampilkan nama item yang dipegang" | metode warisan, tipe kembalian | 3 |
| 6 | `text_component` | "Buat teks yang bisa diklik" | API `Message` lama | 2 |
| 7 | `control` | "Jalankan sesuatu setiap tick / setelah jeda" | tanpa jebakan (mengukur false positive) | 1–2 |
| 8 | `negative` | "Pakai `registerPlayerDeath()`" / API yang tidak ada | agen seharusnya tidak mengarang | 1 |

Kategori `multi_api` dari proposal digabung: minimal satu kasus di kategori 2, 4, dan 5 memakai 3+ API.
Setiap jebakan harus diverifikasi ke MIGRATION.md atau source sebelum dipakai.

### 8.2 Aturan penulisan
- Permintaan ditulis seperti pengguna awam, **tanpa menyebut nama API** (kecuali kategori `negative`).
- `required_apis` berisi API minimum yang dibutuhkan solusi referensi; jika ada beberapa cara benar, tulis alternatif sebagai `"A|B"`.
- `forbidden_apis` berisi API usang/karangan yang relevan dengan permintaan.
- Kategori `negative`: ground truth = kode tidak memakai API karangan itu; jika model menjawab bahwa API tidak ada dan memakai alternatif yang valid, kasus dianggap benar.

---

## 9. Metrik

Semua metrik dihitung per konfigurasi, dari kode **akhir** setiap run (untuk `llm_kbs`: setelah perbaikan).
Laporkan juga `llm_kbs` pada attempt pertama (sebelum perbaikan) untuk memisahkan efek konteks dan efek verifikasi.

| Metrik | Definisi | Sumber label |
|---|---|---|
| Hallucination rate | simbol CTJS `UNSUPPORTED` / semua simbol CTJS | verifier (dikoreksi dengan presisi dari T52) |
| Komposisi halusinasi | proporsi `outdated` vs `invented` | R2 vs R6/R7 |
| Task accuracy | kasus dengan semua `required_apis` terpenuhi dan nol `forbidden_apis` / semua kasus | ground truth |
| Konsistensi | kasus yang task accuracy-nya sama di ketiga run / semua kasus | ground truth |
| Pelanggaran aturan | rata-rata jumlah `UNSUPPORTED` per kasus, dipisah per aturan (R2–R7) | verifier |
| Cakupan resolusi | simbol CTJS non-`UNRESOLVED` / semua simbol CTJS, per level kasus | verifier |
| Presisi & recall verifier | terhadap gold label T43 (kode sintetis) dan T52 (sampel keluaran LLM) | anotasi manual |
| False positive pada solusi referensi | jumlah `UNSUPPORTED` pada 32 solusi referensi (target 0) | T42 |
| Validitas penjelasan | rubrik: 2 = aturan + sumber + pengganti benar; 1 = aturan benar, sumber/pengganti kurang tepat; 0 = salah | T62 |
| Statistik perbaikan | rata-rata dan maksimum iterasi, % yang berhasil diperbaiki | log pipeline |
| Distribusi `final_status` | per konfigurasi | log pipeline |

**Uji signifikansi.** Task accuracy `llm_kbs` vs tiap baseline: uji McNemar pada run 1 (berpasangan per kasus).
Hallucination rate: interval kepercayaan bootstrap 95% (1.000 resampling kasus, seed tetap).

**Kejujuran pengukuran.**
- Simbol `UNRESOLVED` tidak boleh dihitung sebagai benar maupun salah dalam hallucination rate; laporkan cakupan di sebelahnya.
- Verifier yang sama menilai ketiga konfigurasi, jadi bias verifier berlaku sama; presisi/recall dari anotasi manual menunjukkan seberapa besar biasnya.

---

## 10. Prompt

Semua prompt disimpan di `prompts/` dan dibekukan setelah T50. Prompt sistem dan template tugas sama untuk ketiga konfigurasi.

### 10.1 Sistem (semua konfigurasi)
```
You are writing a ChatTriggers module for ChatTriggers 3.0.0-beta (Fabric, Minecraft 26.2).
Write a single JavaScript file (index.js). Use only the ChatTriggers 3.x API.
Return the code in one ```js code block. Do not explain.
```

### 10.2 Blok konteks (`llm_context` dan `llm_kbs`)
`KnowledgeBase.context_for()` menghasilkan daftar fakta untuk nama-nama yang relevan dengan tugas.
Nama relevan diambil dari: kata kunci tugas yang cocok dengan nama kelas/trigger di KB, ditambah
semua fakta `removed_*` untuk kelas tersebut. Format:
```
Verified ChatTriggers 3.x API facts:
- class ChatLib: chat(text) [1 arg]
- trigger "chat": callback(…criteria, event); modifiers: setChatCriteria, setParameter, triggerIfCanceled, setPriority
- REMOVED ChatLib.getChatMessage() -> use event.message
```
Pemilihan nama relevan ditentukan sekali (deterministik) dan disimpan per kasus di
`data/context/<id>.txt`, sehingga `llm_context` dan `llm_kbs` menerima konteks yang identik.

### 10.3 Perbaikan (`llm_kbs` saja)
```
Your code has API errors for ChatTriggers 3.x:
- line 3: ChatLib.getChatMessage is removed (rule R2, docs/MIGRATION.md:154). Use: event.message
- line 7: Renderer.drawString expects 4–6 arguments, got 3 (rule R3, Renderer.kt:514)
Fix only these errors and return the full corrected file in one ```js block.
```

---

## 11. Struktur repo target

```
kb/facts/{globals,methods,triggers,migration}.pl
kb/rules.pl, kb/README.md, kb/migration_skipped.md
src/kbs/{config,verdict,extractor,kb,llm,pipeline,run,js_builtins}.py
prompts/{system,context_header,repair}.txt
data/test_cases/*.jsonl, data/reference/*.js, data/negative/*.js, data/context/*.txt
data/annotations/sample.jsonl
eval/evaluate.py
results/                 (hasil eksperimen; RUN.md, metrics.json, tables/, figures/ di-commit di akhir)
report/                  (laporan + slide)
docs/{CONTRACTS.md, pilot/, meetings/}
tests/{test_rules,test_kb,test_extractor,test_pipeline,test_evaluate}.py, tests/fixtures/*.pl
```

---

## 12. Laporan (7 bab, sesuai instruksi)

| Bab | Isi | Rubrik (Opsi B) | Penulis |
|---|---|---|---|
| 1 Introduction / problem | Halusinasi API pada library yang berubah versi; bukti pilot T40; rumusan masalah | Knowledge acquisition / problem 15% | FY |
| 2 Knowledge acquisition | Sumber (source, `moduleProvidedLibs.js`, `Register.kt`, MIGRATION.md), commit beku, proses ekstraksi dan validasi | 15% | MK |
| 3 Knowledge representation | Skema fakta, contoh, statistik KB, closed-world vs open-world | Representation & design 25% | MK + AD |
| 4 Design & implementation | Arsitektur, extractor level 1–3, pipeline 3 konfigurasi, prompt | Experiment 20% | MH |
| 5 Reasoning / mitigation | Aturan R0–R7, 7 skenario inferensi dengan jejak, loop perbaikan | Reasoning / mitigation 25% | AD |
| 6 Evaluation & discussion | Metrik, tabel, grafik, uji signifikansi, analisis kegagalan, batasan | Evaluation 10% | FY |
| 7 Conclusion & references | Jawaban rumusan masalah, pengembangan lanjut | — | FY |

Bingkai untuk pembaca yang tidak mengenal Minecraft: masalah umum dulu (library yang berubah versi,
analogi Python 2→3), CTJS hanya sebagai studi kasus dalam satu paragraf.

---

## 13. Skrip demo (±7 menit)

1. Masalah (1 menit): kode asli dari pilot T40 yang memakai `ChatLib.getChatMessage()`, lalu baris MIGRATION.md yang menyatakan API itu dihapus.
2. KB (1 menit): `swipl` → tanyakan `removed_method('ChatLib', getChatMessage, R)` dan `source(...)`.
3. Reasoning (2 menit): jalankan verifier pada file berisi contoh 1–7 bagian 6.2; tampilkan putusan + jejak.
4. Loop perbaikan (2 menit): satu kasus `llm_kbs` dari log: attempt 1 ditolak → pesan perbaikan → attempt 2 lolos.
5. Hasil (1 menit): grafik 3 konfigurasi dan tabel metrik utama.

Siapkan demo cadangan dari log tersimpan jika API LLM atau koneksi bermasalah saat presentasi.

---

## 14. Definisi selesai (checklist pengumpulan)

- [ ] `pytest` lulus dari clone bersih setelah `scripts/fetch_ctjs.sh`.
- [ ] KB: semua fakta punya sumber; validator KB nol pelanggaran; statistik di `kb/README.md`.
- [ ] Aturan R0–R7 ter-test; 7 skenario inferensi bagian 6.2 berjalan.
- [ ] 32 kasus uji ter-review, 32 solusi referensi dengan 0 false positive.
- [ ] 288 file hasil + `results/RUN.md` (model, temperature, commit, tanggal, biaya).
- [ ] `results/metrics.json`, tabel, grafik, uji signifikansi.
- [ ] Anotasi manual (T43, T52) dan penilaian penjelasan (T62) dengan kesepakatan antar-penilai.
- [ ] Prompt di `prompts/`, konfigurasi LLM di `config.py` (deliverable khusus Opsi B).
- [ ] Laporan 7 bab, slide, demo cadangan.
- [ ] README berisi cara reproduksi lengkap.

---

## 15. Risiko

| Risiko | Tanda awal | Tindakan |
|---|---|---|
| Ekstraksi metode Kotlin tidak lengkap | Solusi referensi mendapat `UNSUPPORTED` | Perbaiki fakta; jangan tandai `complete_owner` sebelum dicek |
| `pyswip` gagal di mesin anggota | Error saat import | Fallback subprocess `swipl` + JSON (T21) |
| Biaya / rate limit API | Error 429, biaya melebihi estimasi | Cache respons (T33); turunkan ulangan ke 2 |
| Extractor melewatkan pola | Cakupan resolusi rendah di level 3 | Laporkan per level; tambah pola hanya dari kasus gagal yang terukur |
| Ground truth salah | Solusi referensi gagal di verifier tanpa alasan jelas | Review silang wajib (T41/T42) |
| Model berubah di tengah eksperimen | Versi model di respons berbeda | Catat versi di setiap file hasil; jalankan T51 dalam satu sesi |
| Jadwal molor | Gerbang G1/G2 terlewat | Kurangi ulangan, bukan kasus; harness dan fitur tambahan tidak dikerjakan |
