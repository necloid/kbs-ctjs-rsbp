# Handoff — status per 2026-12-07

Ringkasan sesi kerja Claude Code (mode otomatis) untuk anggota tim. Detail per tugas ada di
`docs/PROGRESS.md`, termasuk daftar **Pertanyaan terbuka untuk tim**. Rencana: `PROJECT.md`. Format data: `docs/CONTRACTS.md`.

## 1. Keadaan repo

- **Branch lokal belum di-push dan belum di-merge.** `main` dan `origin/main` masih di skeleton `c3e3ed8`.
  Semua pekerjaan ada di satu rantai branch bertumpuk: setiap branch `t<ID>-<slug>` dibuat di atas branch sebelumnya.
  Branch paling ujung, `t60-evaluate`, sudah berisi semuanya:

  ```
  c3e3ed8 skeleton → t10 → t12 → t11 → t13 → t14 → chore(CLAUDE.md) → t20(+T22) → t21
          → t30(T30–T32) → t33 → t34 → t41 → t42 → t43 → t60 → (handoff ini)
  ```
  Saran: review lalu merge `t60-evaluate` ke `main` sekaligus. Merge per branch tidak perlu, karena urutannya sudah linear.
- **Test:** `python -m pytest -q` menghasilkan **165 passed**. Butuh `swipl` dan `node` di PATH.
- **Pemeriksaan kasus:** `python scripts/check_cases.py` menghasilkan 32 kasus dengan 0 error.
- **Perubahan yang belum di-commit:** `scripts/fetch_ctjs.sh` (hanya mode file 755→644, perubahan lokal). Sengaja tidak disentuh.

## 2. Yang sudah dibuat

| Tugas | Hasil | Status |
|---|---|---|
| T10 | `kb/facts/globals.pl`: 61 kelas + 33 global | done |
| T11 | `kb/facts/methods.pl`: 2257 `method/4`, 51 `extends`, 639 `returns`, 86 `complete_owner` | **review** |
| T12 | `kb/facts/triggers.pl`: 39 trigger, 16 `callback_arg` | done |
| T13 | `kb/facts/migration.pl`: 105 fakta `removed_*`; 109 butir dilewati, dicatat di `kb/migration_skipped.md` | **review** |
| T14 | `scripts/validate_kb.py`: 3287 fakta, 0 pelanggaran | done |
| T20/T22 | `kb/rules.pl`: aturan R0–R7, rantai pengganti, jenis halusinasi | done |
| T21 | `src/kbs/kb.py`: jembatan pyswip (satu-satunya modul yang menyentuh Prolog) | done |
| T30–T32 | `src/kbs/extractor.py`: extractor JS level 1–3 (tree-sitter) | done |
| T33 | `src/kbs/llm.py`: `DeepSeekBackend` + cache + `MockBackend` | **review** (belum pernah memanggil API sungguhan) |
| T34 | `src/kbs/pipeline.py`, `context.py`, `run.py`, `prompts/*.txt`; gerbang G1 tercapai | **review** |
| T41/T42 | 32 kasus uji di `data/test_cases/*.jsonl` + 32 solusi referensi di `data/reference/` | **review** |
| T43 | 16 kode jebakan di `data/negative/*.js` + `labels.jsonl` (68 label) | **review** |
| T60 | `eval/evaluate.py`: semua metrik bagian 9, tabel CSV, dan 2 grafik | done |

Hasil uji ujung ke ujung dengan `MockBackend` (bukan data eksperimen):
- Verifier terhadap label T43: presisi 1.0, recall 18/19. Satu label terlewat: `text-01` `setClickAction` diputus UNRESOLVED R6', karena owner `TextComponent` tidak lengkap.
- 0 UNSUPPORTED pada 32 solusi referensi.

## 3. Yang perlu dikerjakan manusia (urut prioritas)

1. **T02: konfirmasi model.** `src/kbs/config.py` berisi `LLM_MODEL = "deepseek-v4.1-flash"` dengan tanda TODO. Pastikan nama modelnya dan `DEEPSEEK_BASE_URL`.
2. **Review tabel sinonim** `SYNONYMS` di `src/kbs/context.py`. Tabel ini memetakan kata Indonesia ke kelas/trigger yang masuk konteks. Isinya subjektif, dan harus beres sebelum T50 karena prompt dibekukan setelah pilot.
3. **Kasus uji (T41/T42).**
   - Isi `reviewed_by` di semua 32 kasus (sekarang masih kosong).
   - Cek `request` / `required_apis` / `forbidden_apis` terhadap source.
4. **Label jebakan (T43).** `data/negative/labels.jsonl` ditulis agen, jadi perlu diperiksa FY + AD sebelum dipakai sebagai gold.
5. **Review KB (T11/T13).**
   - Cek 10 fakta acak; daftarnya ada di PROGRESS, pertanyaan T11.
   - Bagi butir MIGRATION ke 4 orang.
6. **Jawab pertanyaan terbuka** di PROGRESS.md. Yang paling penting:
   - Perubahan 1 test skeleton di T20. Test lama diubah; mohon dikonfirmasi.
   - Format `callback_arg` (indeks 0-based / `last`).
   - Format anotasi T52. Usulnya: sama dengan `labels.jsonl` + `config`/`run`.
7. **T00/T01/T40/T52/T62/T70/T71.** Tugas HUMAN; agen tidak menandainya selesai.

## 4. Langkah berikutnya: T50 (pilot, butuh API berbayar)

- **Kenapa butuh DeepSeek:**
  - Proyek mengukur halusinasi API pada kode yang ditulis LLM sungguhan.
  - Semua yang ada sekarang adalah alat ukurnya, dan baru dites dengan mock.
  - DeepSeek adalah pilihan rencana (T02). Backend diabstraksi (`LLMBackend`), jadi penyedia lain yang kompatibel OpenAI bisa dipakai, asal tim setuju.
- **Cakupan:** 3 kasus (`event-02`, `render-01`, `player-01`) × 3 konfigurasi × 1 run, jadi **9–15 panggilan**.
- **Cara menjalankan** (setelah langkah 1–2 di atas):
  ```bash
  export DEEPSEEK_API_KEY=...        # hanya env, jangan ditulis ke file
  PYTHONPATH=src python -m kbs.run --config all --runs 1 \
      --ids event-02,render-01,player-01 --backend deepseek          # tanpa --yes: tampilkan estimasi saja
  PYTHONPATH=src python -m kbs.run ... --backend deepseek --yes      # benar-benar memanggil API
  python eval/evaluate.py                                            # metrik ke results/
  ```
  Respons di-cache di `results/_cache/`, jadi run ulang tidak memanggil API lagi.
- **Yang dicek di pilot:**
  - Balasan berisi blok ```js yang bisa diekstrak.
  - Konteks masuk akal.
  - Loop perbaikan `llm_kbs` bekerja.
- **Setelah pilot lolos:**
  - Bekukan `prompts/` dan `data/context/`.
  - Catat hash commit di `results/RUN.md`.
  - Lanjut T51: 32 kasus × 3 konfigurasi × 3 run, **288–480 panggilan**, juga butuh persetujuan.
  - Lalu T52 (anotasi), T61 (analisis kegagalan), T62, dan T72 (README).

## 5. Keputusan desain penting (detail di PROGRESS.md)

- **Kunci cache memuat tag** `<case>/<config>/run<n>/attempt<k>`. Tujuannya agar run 1–3 dengan temperature 0 tetap dipanggil terpisah.
- **Prompt perbaikan** dikirim sebagai satu giliran: permintaan awal + kode sebelumnya + daftar masalah.
- **`UNRESOLVED_API` hanya menghitung** reason `owner_incomplete` / `no_rule_applies`. Owner `?`, `java_access`, dan global non-CTJS tidak dihitung.
- **Extractor tidak mencatat** pemakaian pada literal/builtin JS/objek Java maupun member universal (`toString`, dll.). Dengan begitu R6 tidak salah memvonis member `Object`, dan aturan tidak perlu diubah.
- **Metrik:**
  - "Simbol CTJS" = verdict selain `java_access` / `unknown_owner` / `external_global`.
  - McNemar memakai uji exact.
  - Bootstrap memakai seed 20251.
  - `llm_kbs@first` = hasil sebelum perbaikan.

## 6. Aturan kerja (dari CLAUDE.md)

- Fakta API tidak boleh ditulis dari ingatan; selalu dengan `source/3` ke `vendor/ctjs`.
- Kurang bukti → `UNRESOLVED`, bukan `UNSUPPORTED`.
- Jangan mengubah `docs/CONTRACTS.md` / PROJECT.md §6 tanpa persetujuan tim.
- Kode hasil LLM hanya di-`node --check`, tidak pernah dijalankan.
