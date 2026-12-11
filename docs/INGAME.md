# Pengujian di dalam game

Minecraft 26.2, instance Prism "26.2 Mod Dev", mod `ctjs-3.0.0-beta.jar` (`fabric.mod.json`
mencatat `version: "3.0.0-beta"` tanpa hash commit di metadata; commit build mod tidak diketahui dan
bisa berbeda dari commit beku `0bbc75e`). Dunia singleplayer. Tanggal 2026-12-07 (batch awal + pilot)
dan 2026-12-11 (demo batch 1–5). Satu penguji (Mikail);
hasil dicatat dari pengamatan penguji, dibantu log modul uji. Log mentah ada di `results/ingame/` (tidak di-commit).

## Solusi referensi (32 dari 32: 29 lulus, 3 terhambat bug mod)

| Kasus | Pertama kali | Sebab gagal | Setelah diperbaiki |
|---|---|---|---|
| chat-01 | gagal | pesan hilang: `ChatLib.chat` diabaikan saat pemain belum ada (dugaan dari source) | lulus (terverifikasi ulang 2026-12-11) |
| chat-02 | lulus | | |
| chat-03 | lulus | | |
| chat-04 | lulus | | |
| control-01 | lulus | | |
| control-02 | lulus | | |
| control-03 | lulus | | |
| control-04 | lulus | | |
| event-01 | lulus | | |
| event-02 | gagal | `ChatLib.chat` di trigger chat memicu dirinya sendiri | lulus (terverifikasi ulang 2026-12-11) |
| event-03 | lulus | | |
| event-04 | lulus | | |
| negative-01 | lulus | | |
| negative-02 | gagal | sama seperti event-02 | lulus (terverifikasi ulang 2026-12-11; catatan: di layar game tampil penuh per penguji, hanya `[System] [CHAT]` `latest.log` yang mencatat `<`, tanpa loop) |
| negative-03 | terhambat (bug mod) | tidak dijalankan di game (bukti source): memakai `Renderer3d.drawLine`, terkena `NullPointerException` pada `BufferBuilder.addVertex` (`"this.instance" is null`) akibat `worldRenderer.beginRenderLayer(...)` dikomentari di `Renderer3d.kt:42` pada `ctjs-3.0.0-beta.jar` | |
| negative-04 | lulus | | |
| player-01 | lulus | | |
| player-02 | lulus | | |
| player-03 | lulus (catatan bug mod) | catatan: jarak tercetak akurat (`Cow berjarak 2.5 blok`), tetapi terpicu/tercetak 2x per pukulan karena bug mod (`PlayerMixin.java:36-60`: `chattriggers$entityDamage` dan `chattriggers$entityDamageSweeping` sama-sama mengait `Entity;hurtOrSimulate` pada `Player.attack`); solusi referensi memakai API yang tepat tanpa guard dedup tambahan | |
| player-04 | lulus | | |
| render-01 | lulus | | |
| render-02 | terhambat (bug mod) | `NullPointerException` pada `BufferBuilder.addVertex` (`"this.instance" is null`): `Renderer.drawRect` memanggil `Renderer3d.begin`/`pos`, sedangkan `worldRenderer.beginRenderLayer(...)` dikomentari di `Renderer3d.kt:42` pada `ctjs-3.0.0-beta.jar` | |
| render-03 | terhambat (bug mod) | sama seperti `render-02` (`Renderer3d.drawLine` memanggil `Renderer3d.begin`/`pos`) | |
| render-04 | lulus | | |
| text-01 | lulus | | |
| text-02 | lulus | | |
| text-03 | lulus | | |
| text-04 | lulus | | |
| trigger-01 | lulus | | |
| trigger-02 | lulus | | |
| trigger-03 | lulus | | |
| trigger-04 | lulus | | |

Ketiga kegagalan pertama kali (`chat-01`, `event-02`, `negative-02`) lolos semua pemeriksaan otomatis. Kasus `render-02`, `render-03`, dan `negative-03` tidak dihitung sebagai kegagalan solusi referensi karena terhambat bug pada build mod `ctjs-3.0.0-beta.jar`.

## Keterbatasan

- Knowledge base hanya memeriksa bahwa sebuah API ada pada source acuan, bukan bahwa API tersebut berfungsi pada build mod ini.

## Catatan Demo

- **Masukan penguji:** "so far so good", dengan usulan skenario demo interaktif yang dapat menggerakkan pemain (mis. `+5 X` / `-6 Z`) atau berinteraksi dengan slot inventory (memindahkan item dari slot X ke slot Y).
- **Kesiapan API CTJS & KB untuk usulan demo:**
  - Gerakan terprogram: tidak ada API pindah koordinat langsung (`setPosition`), tetapi KB dan `ctjs` mendukung `Client.getKeyBindFromDescription("key.forward")` / `Client.getKeyBindFromKey(...)` + `KeyBind.setState(true/false)` dikombinasikan dengan `Player.getX()`/`getZ()` pada `tick`.
  - Manipulasi slot inventory: didukung penuh di KB dan `ctjs` melalui `Player.getContainer()` (`Player.kt:338`), `Inventory.click(slot, shift, button)` (`Inventory.kt:120`), `Inventory.drag(...)`, `Inventory.drop(...)`, dan `ClickAction` saat layar container/inventory terbuka.
- **Kasus teruji yang direkomendasikan untuk demo saat ini** (mengecualikan 3 kasus terhambat bug mod `render-02`, `render-03`, `negative-03`; `player-03` juga sebaiknya tidak dimasukkan ke demo langsung, atau dijelaskan bahwa cetak ganda per pukulan berasal dari bug mod `PlayerMixin.java:36-60` jika tetap ditampilkan):
  - Visual/HUD & komponen chat interaktif: `render-04`, `player-04`, `text-01`, `text-02`, `text-03`, `text-04`.
  - Perintah & reaksi event/aksi: `control-03`, `control-04`, `event-01`, `event-04`, `trigger-01`, `trigger-02`, `trigger-03`, `trigger-04`.

## Kode LLM yang disetujui checker (pilot, `llm_kbs`, model qwen3.5:35b)

| Kasus | Hasil di game |
|---|---|
| event-02 | gagal: pemain terputus, `Illegal characters in chat` (`ChatLib.say`) |
| render-01 | gagal: `TypeError: Cannot find function #drawString` pada argumen `ctx` |
| player-01 | gagal: sama seperti render-01 |

Checker menyetujui ketiganya; ketiganya gagal. Contoh ini terlalu kecil untuk dijadikan angka tingkat kesalahan.
