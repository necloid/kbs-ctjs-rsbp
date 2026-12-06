# Evaluasi

Membaca `results/` dan `data/test_cases/`, lalu menghitung metrik per konfigurasi:

- API hallucination rate (dipisah: usang vs karangan)
- Akurasi tugas (semua `required_apis` ada, tidak ada `forbidden_apis`)
- Konsistensi antar 3 ulangan
- Pelanggaran aturan per jenis
- Validitas penjelasan (rubrik manual)
- Presisi dan recall verifier terhadap ground truth
- Cakupan resolusi (% pemakaian API yang tidak `UNRESOLVED`), dilaporkan per level

Skrip menyusul (`evaluate.py`).
