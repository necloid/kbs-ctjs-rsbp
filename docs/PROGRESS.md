# Progress

Status: `todo` | `in_progress` | `review` (menunggu review manusia) | `blocked` | `done`.
Diupdate oleh Claude Code dan anggota tim di akhir setiap tugas.

| ID | Label | Tugas | Pemilik, dependensi | Status | Catatan |
|---|---|---|---|---|---|
| T00 | HUMAN | Push repo dan setup lokal | FY | todo | |
| T01 | HUMAN | Rapat kontrak | semua | todo | |
| T02 | HUMAN | Konfirmasi model LLM | MH | todo | |
| T10 | AGENT | Daftar global dan kelas terekspos | MK, T01 | done | 61 `class` + 33 `global` di `kb/facts/globals.pl`, semua ber-`source/3` (baris di `moduleProvidedLibs.js`); skrip `scripts/extract_globals.py`, test `tests/test_extract_globals.py`. Review: kelas non-CTJS (GL11, ArrayList, Keyboard) dicatat sebagai `global`; `console` ikut ditambahkan (baris 243). |
| T11 | AGENT+REVIEW | Metode, argumen, pewarisan, tipe kembalian | MK, T10 | todo | |
| T12 | AGENT | Trigger dan argumen callback | MK, T10 | done | 39 `trigger/2` (38 + alias `renderworld`) dan 16 `callback_arg/4` di `kb/facts/triggers.pl`, semua ber-`source/3`; skrip `scripts/extract_triggers.py`, test `tests/test_extract_triggers.py`. Review: lihat pertanyaan terbuka T12. |
| T13 | AGENT+REVIEW | Anotasi MIGRATION.md | MK koordinator; butir dibagi 4 orang, T01 | todo | |
| T14 | AGENT | Validator KB | MK, T10–T13 | todo | |
| T20 | AGENT | Implementasi aturan R0–R7 | AD, T01; fakta contoh cukup untuk mulai | todo | |
| T21 | AGENT | Jembatan Python | AD, T20 | todo | |
| T22 | AGENT | Final replacement & jenis halusinasi | AD, T20 | todo | |
| T30 | AGENT | Extractor level 1 | MH, T01 | todo | |
| T31 | AGENT | Extractor level 2 | MH, T30 | todo | |
| T32 | AGENT | Extractor level 3 | MH, T31, T21 | todo | |
| T33 | AGENT | Backend LLM | MH, T02 | todo | |
| T34 | AGENT | Pipeline tiga konfigurasi | MH, T21, T30, T33 | todo | |
| T40 | HUMAN | Uji coba awal ke LLM | FY, — | todo | |
| T41 | AGENT+REVIEW | 12 kasus pertama | FY, T01 | todo | |
| T42 | AGENT+REVIEW | 20 kasus sisanya | FY, T41 sudah di-review | todo | |
| T43 | AGENT+REVIEW | Kode jebakan untuk menguji verifier | FY + AD, T42 | todo | |
| T50 | AGENT+APPROVAL | Pilot | MH, G2 | todo | |
| T51 | AGENT+APPROVAL | Run penuh | MH, T50 | todo | |
| T52 | HUMAN | Anotasi manual | FY koordinator, semua, T51 | todo | |
| T60 | AGENT | `eval/evaluate.py` | FY, mulai dari data palsu sejak pekan 14 | todo | |
| T61 | AGENT+REVIEW | Analisis kegagalan | FY + semua, T60 | todo | |
| T62 | HUMAN | Penilaian validitas penjelasan | FY + AD, T51 | todo | |
| T70 | HUMAN | Laporan 7 bab | FY editor; bab dibagi, bagian 12 | todo | |
| T71 | HUMAN | Slide + demo | semua; skrip demo di bagian 13 | todo | |
| T72 | AGENT | README final | MH | todo | |

## Gerbang

| Gerbang | Syarat | Status |
|---|---|---|
| G1 | Satu kasus berjalan ujung ke ujung dengan `MockBackend` | todo |
| G2 | Pilot 3 kasus × 3 konfigurasi dengan LLM asli | todo |
| G3 | 288 file hasil lengkap | todo |
| G4 | Tabel & grafik final, draft laporan | todo |

## Pertanyaan terbuka untuk tim

- T12: `callback_arg` memakai indeks 0-based atau `last` (contoh kontrak hanya menunjukkan `last`). Perlu disetujui bila format ini dianggap perubahan kontrak.
- T12: tipe `'ChatTrigger.Event'` (kelas bersarang, bukan `class/1`) dipakai untuk argumen event `chat`/`actionbar`; T11 perlu `extends('ChatTrigger.Event','CancellableEvent')` dan `message`, dan validator T14 jangan menandainya sebagai tipe tak dikenal.
- T12: `callback_arg` bersumber dari pemanggil `triggerAll`, bukan KDoc, karena KDoc `Register.kt` tidak sesuai kode (mis. `guirender`). Argumen yang tipenya tidak pasti sengaja tidak ditulis (daftar di `kb/README.md`).
- Lingkungan: `swipl` belum terpasang; `scripts/fetch_ctjs.sh` memakai `python3` yang tidak ada di Windows ini (diganti `python` secara manual).
