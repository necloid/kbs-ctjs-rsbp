# Pengujian di dalam game

Minecraft 26.2, instance Prism "26.2 Mod Dev", mod `ctjs-3.0.0-beta.jar` (commit build mod tidak diketahui;
bisa berbeda dari commit beku `0bbc75e`). Dunia singleplayer. Tanggal 2026-12-07. Satu penguji (Mikail);
hasil dicatat dari pengamatan penguji, dibantu log modul uji. Log mentah ada di `results/ingame/` (tidak di-commit).

## Solusi referensi (8 dari 32 diuji)

| Kasus | Pertama kali | Sebab gagal | Setelah diperbaiki |
|---|---|---|---|
| chat-01 | gagal | pesan hilang: `ChatLib.chat` diabaikan saat pemain belum ada (dugaan dari source) | lulus |
| chat-02 | lulus | | |
| chat-03 | lulus | | |
| chat-04 | lulus | | |
| event-02 | gagal | `ChatLib.chat` di trigger chat memicu dirinya sendiri | lulus |
| negative-02 | gagal | sama seperti event-02 | lulus |
| player-01 | lulus | | |
| render-01 | lulus | | |

Ketiga kegagalan lolos semua pemeriksaan otomatis.

## Kode LLM yang disetujui checker (pilot, `llm_kbs`, model qwen3.5:35b)

| Kasus | Hasil di game |
|---|---|
| event-02 | gagal: pemain terputus, `Illegal characters in chat` (`ChatLib.say`) |
| render-01 | gagal: `TypeError: Cannot find function #drawString` pada argumen `ctx` |
| player-01 | gagal: sama seperti render-01 |

Checker menyetujui ketiganya; ketiganya gagal. Contoh ini terlalu kecil untuk dijadikan angka tingkat kesalahan.
