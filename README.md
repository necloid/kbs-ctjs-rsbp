# KBS-CTJS: Mitigasi Halusinasi API LLM dengan Knowledge Base dan Rule Engine

Final Project RSBP (EF234505), Kelas C, Opsi B (Identify & Mitigate LLM Limitations).

LLM sering memakai API yang sudah dihapus atau tidak pernah ada ketika menulis kode untuk
library yang baru berubah besar. Proyek ini membangun knowledge base API dari source code
resmi dan rule engine SWI-Prolog yang memeriksa kode buatan LLM, memberi putusan beserta
alasan dan sumbernya, lalu meminta LLM memperbaiki kesalahannya.

Studi kasus: ChatTriggers (CTJS) 3.x, framework scripting JavaScript yang baru di-rewrite
dari versi 2 ke versi 3. Sumber pengetahuan: repositori [Synnerz/ctjs](https://github.com/Synnerz/ctjs)
pada commit yang dibekukan di `src/kbs/config.py`.

Rencana eksekusi lengkap (tugas, aturan, metrik, timeline): [PROJECT.md](PROJECT.md). Status tugas ada di [docs/PROGRESS.md](docs/PROGRESS.md).

## Alur sistem

```
Tugas → LLM menulis kode JS → extractor: daftar pemakaian API
      → rule engine (KB + aturan Prolog) → putusan + jejak
      → (konfigurasi Proposed) alasan penolakan dikirim balik ke LLM, maks. 2 perbaikan
```

## Tiga konfigurasi eksperimen

| Konfigurasi | Masukan ke LLM | Rule engine |
|---|---|---|
| `llm_only` | Tugas saja | Hanya untuk menilai hasil |
| `llm_context` | Tugas + fakta KB yang relevan | Hanya untuk menilai hasil |
| `llm_kbs` | Tugas + fakta KB yang relevan | Memeriksa kode dan memicu perbaikan |

Model, prompt sistem, dan temperature sama untuk ketiganya (`src/kbs/config.py`).

## Struktur repo

```
kb/
  facts/          fakta Prolog hasil ekstraksi (satu file per jenis fakta)
  rules.pl        aturan penalaran dan putusan
src/kbs/
  config.py       commit CTJS, model, temperature, jumlah ulangan
  verdict.py      format putusan + jejak (kontrak antar-modul)
  extractor.py    kode JS → daftar ApiUsage
  kb.py           jembatan Python ↔ Prolog
  llm.py          antarmuka backend LLM
  pipeline.py     menjalankan tiga konfigurasi
data/test_cases/  kasus uji + ground truth (JSONL)
eval/             skrip perhitungan metrik
results/          keluaran eksperimen (tidak di-commit)
scripts/          utilitas (mengambil source CTJS, dll.)
docs/CONTRACTS.md format data yang disepakati tim
tests/            unit test
```

## Setup

Kebutuhan: Python 3.11+, SWI-Prolog 9+, Node.js 18+ (untuk `node --check`).

```bash
pip install -r requirements.txt
bash scripts/fetch_ctjs.sh        # mengambil source CTJS ke vendor/ctjs (tidak di-commit)
swipl -q -g "consult('kb/rules.pl'), halt"   # cek aturan bisa dimuat
pytest
```

Untuk backend berbayar (`--backend nanogpt` dengan model beku `deepseek/deepseek-v4.1-flash-1017` di
`src/kbs/config.py`, atau `--backend deepseek`): salin `.env.example` ke `.env`, lalu isi
`NANOGPT_API_KEY` atau `LLM_API_KEY`. Penyedia lain yang bertipe OpenAI bisa dipakai dengan mengganti
`LLM_BASE_URL` dan `LLM_MODEL` (wajib `--yes` saat menjalankan `python -m kbs.run`).

## Verifikasi dan jejak hasil

```bash
python scripts/verify.py                            # periksa pipeline tanpa memanggil API
python scripts/verify.py --results results/<folder> # + asal-usul dan hitung ulang verdict suatu hasil
```

Keluaran `PASS`/`FAIL` diperiksa mesin; `UNPROVEN` masih butuh manusia atau pengujian di Minecraft.
Setiap folder hasil punya `manifest.json` (model, endpoint, hash KB/kode/prompt/kasus, commit git).
Satu folder hanya untuk satu setup, jadi pakai `--out` baru setelah ada yang berubah.

## Pembagian tugas

| Anggota | Tanggung jawab | Folder utama |
|---|---|---|
| Mikail Ibrahim Hakim | Knowledge base: ekstraksi fakta dari source dan MIGRATION.md | `kb/facts/`, `scripts/` |
| Adriel Mahira Dharma | Aturan Prolog, putusan, jejak penjelasan | `kb/rules.pl`, `src/kbs/kb.py` |
| Mahirah Yasmin Aulia Mawahib | Extractor JS, backend LLM, pipeline tiga konfigurasi | `src/kbs/extractor.py`, `llm.py`, `pipeline.py` |
| Fayza Lathifah Humam | Kasus uji, ground truth, evaluasi, laporan | `data/test_cases/`, `eval/` |

Semua anggota memeriksa silang ground truth dan aturan.

## Aturan kerja

- Setiap fakta di KB wajib punya sumber (file + baris) di source CTJS atau MIGRATION.md.
- Jangan pernah menyatakan API valid berdasarkan ingatan LLM.
- Tidak cukup bukti → putusan `UNRESOLVED`, bukan `UNSUPPORTED`.
- Ubah format di `docs/CONTRACTS.md` hanya setelah disepakati tim.
