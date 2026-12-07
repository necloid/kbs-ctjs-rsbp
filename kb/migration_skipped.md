# Butir MIGRATION.md yang tidak dijadikan fakta (T13)

<!-- GENERATED oleh scripts/build_migration.py. Jangan diedit manual; ubah tabel SKIPPED di skrip. -->

Sumber: `vendor/ctjs/docs/MIGRATION.md`, bagian *Breaking Changes* (baris 54–216). Setiap butir
tercatat sebagai fakta di `kb/facts/migration.pl` atau di daftar ini. Butir yang sebagian menjadi fakta:
baris 81, baris 144.

Pengganti yang tidak bisa dicek ke KB (tetap ditulis sebagai fakta):

- `event.message`: akses properti pada argumen event `chat`; `ChatTrigger.Event.message` ada di methods.pl
- `Client.currentGui.set`: rantai properti; `Client.currentGui` lalu `set` (bukan satu member)
- `hasControlDown`: diwarisi dari `Screen` Minecraft (Gui : UScreen), tidak ada di source CTJS
- `hasAltDown`: diwarisi dari `Screen` Minecraft (Gui : UScreen), tidak ada di source CTJS
- `hasShiftDown`: diwarisi dari `Screen` Minecraft (Gui : UScreen), tidak ada di source CTJS

| Baris | Butir | Alasan dilewati |
|---|---|---|
| 58 | Wrapper MC punya `.toMC()` | penambahan API, bukan penghapusan |
| 59 | Method server-side dihapus (pengantar) | judul kelompok; butir-butir di bawahnya dicatat sendiri |
| 65 | Method yang dulu mengembalikan string/angka kini mengembalikan enum | perubahan perilaku/argumen/tipe kembalian, bukan API yang dihapus atau berganti nama |
| 71 | Triggers | judul kelompok; butir-butir di bawahnya dicatat sendiri |
| 73 | Penjelasan trigger yang dihapus (pakai Mixin) | penjelasan butir 72; faktanya ada di baris 72 |
| 75 | `playerInteract` meneruskan objek sebagai argumen kedua | perubahan perilaku/argumen/tipe kembalian, bukan API yang dihapus atau berganti nama |
| 76 | `guiMouseClick` menerima boolean tambahan | perubahan perilaku/argumen/tipe kembalian, bukan API yang dihapus atau berganti nama |
| 77 | `guiMouseDrag` menerima dua delta | perubahan perilaku/argumen/tipe kembalian, bukan API yang dihapus atau berganti nama |
| 78 | `guiOpened` menerima `Screen` | perubahan perilaku/argumen/tipe kembalian, bukan API yang dihapus atau berganti nama |
| 81 | `event.message` mengembalikan `TextComponent` dengan `getFormattedText()`/`getUnformattedText()` | perubahan perilaku/argumen/tipe kembalian, bukan API yang dihapus atau berganti nama; bagian `EventLib` dicatat sebagai removed_class |
| 82 | `serverConnect`/`serverDisconnect` tanpa event | perubahan perilaku/argumen/tipe kembalian, bukan API yang dihapus atau berganti nama |
| 83 | `scrolled` meneruskan jumlah scroll | perubahan perilaku/argumen/tipe kembalian, bukan API yang dihapus atau berganti nama |
| 84 | `dropItem` parameter berubah | perubahan perilaku/argumen/tipe kembalian, bukan API yang dihapus atau berganti nama |
| 85 | Detail parameter baru `dropItem` | perubahan perilaku/argumen/tipe kembalian, bukan API yang dihapus atau berganti nama |
| 86 | Detail parameter lama `dropItem` | perubahan perilaku/argumen/tipe kembalian, bukan API yang dihapus atau berganti nama |
| 87 | `renderEntity` tanpa posisi | perubahan perilaku/argumen/tipe kembalian, bukan API yang dihapus atau berganti nama |
| 88 | `spawnParticle` tanpa tipe partikel | perubahan perilaku/argumen/tipe kembalian, bukan API yang dihapus atau berganti nama |
| 89 | `renderOverlay` tanpa event | perubahan perilaku/argumen/tipe kembalian, bukan API yang dihapus atau berganti nama |
| 90 | `itemTooltip` menerima list `TextComponent` | perubahan perilaku/argumen/tipe kembalian, bukan API yang dihapus atau berganti nama |
| 91 | Semua kelas Trigger dihapus dari namespace global | nama kelas lama tidak disebut di MIGRATION.md (tidak bisa dipastikan dari source); nama yang tidak ada di global/1 sudah ditangani R7 (`unknown_global`) |
| 92 | `CancellableEvent` dihapus dari scope global | BERTENTANGAN dengan source sekarang: `CancellableEvent` di-loadClass lagi di moduleProvidedLibs.js (class/1 dari T10), jadi tidak boleh ditulis removed_class |
| 93 | `Message`/`TextComponent` | judul kelompok; butir-butir di bawahnya dicatat sendiri |
| 95 | `TextComponent` mengimplementasi `List<NativeObject>` | perubahan perilaku/argumen/tipe kembalian, bukan API yang dihapus atau berganti nama |
| 96 | `TextComponent` immutable, pakai `withText()` | perubahan perilaku/argumen/tipe kembalian, bukan API yang dihapus atau berganti nama |
| 97 | Perintah `/ct` | perintah chat in-game, bukan API JavaScript |
| 98 | Hapus `/ct copy`; ganti `Client.copy(text)` | perintah chat in-game, bukan API JavaScript |
| 99 | Alias `/ct` dihapus | perintah chat in-game, bukan API JavaScript |
| 100 | `/ct reload` | perintah chat in-game, bukan API JavaScript |
| 101 | `/ct file` | perintah chat in-game, bukan API JavaScript |
| 102 | `/ct settings`, `/ct setting` | perintah chat in-game, bukan API JavaScript |
| 103 | `/ct sim` | perintah chat in-game, bukan API JavaScript |
| 104 | `/ct files` membuka folder modules | perintah chat in-game, bukan API JavaScript |
| 105 | `/ct console` membuka konsol JS | perintah chat in-game, bukan API JavaScript |
| 106 | `Entity` | judul kelompok; butir-butir di bawahnya dicatat sendiri |
| 109 | `getDimension()` mengembalikan enum | perubahan perilaku/argumen/tipe kembalian, bukan API yang dihapus atau berganti nama |
| 110 | `LivingEntity` | judul kelompok; butir-butir di bawahnya dicatat sendiri |
| 114 | `PotionEffect` | judul kelompok; butir-butir di bawahnya dicatat sendiri |
| 115 | API `PotionEffect` dirombak | perubahan perilaku/argumen/tipe kembalian, bukan API yang dihapus atau berganti nama; tidak menyebut member yang dihapus |
| 117 | `Item` | judul kelompok; butir-butir di bawahnya dicatat sendiri |
| 118 | API `Item` dipecah menjadi `Item` dan `ItemType` | perubahan perilaku/argumen/tipe kembalian, bukan API yang dihapus atau berganti nama; tidak menyebut member yang dihapus |
| 121 | `Item` tidak bisa membungkus stack kosong | perubahan perilaku/argumen/tipe kembalian, bukan API yang dihapus atau berganti nama |
| 122 | `NBTTagList.removeTag()` membungkus hasil | perubahan perilaku/argumen/tipe kembalian, bukan API yang dihapus atau berganti nama |
| 123 | `NBTTagCompound.getTag()`/`getTagList()` membungkus hasil | perubahan perilaku/argumen/tipe kembalian, bukan API yang dihapus atau berganti nama |
| 124 | `Chunk` | judul kelompok; butir-butir di bawahnya dicatat sendiri |
| 127 | `Block` | judul kelompok; butir-butir di bawahnya dicatat sendiri |
| 130 | `BlockFace` | judul kelompok; butir-butir di bawahnya dicatat sendiri |
| 132 | Nilai enum `BlockFace` kini UPPER_CASE | nama nilai enum lama tidak disebut, jadi tidak bisa dijadikan fakta |
| 134 | `Scoreboard` | judul kelompok; butir-butir di bawahnya dicatat sendiri |
| 136 | `Scoreboard.getTitle()` mengembalikan `TextComponent` | perubahan perilaku/argumen/tipe kembalian, bukan API yang dihapus atau berganti nama |
| 137 | `Score` | judul kelompok; butir-butir di bawahnya dicatat sendiri |
| 138 | `Score` kini mutable | perubahan perilaku/argumen/tipe kembalian, bukan API yang dihapus atau berganti nama |
| 140 | Tambah `addLine()`, `createTeam()`, ... | penambahan API, bukan penghapusan |
| 141 | `getLines` diurutkan menurun | perubahan perilaku/argumen/tipe kembalian, bukan API yang dihapus atau berganti nama |
| 142 | `Book` memakai `TextComponent` | perubahan perilaku/argumen/tipe kembalian, bukan API yang dihapus atau berganti nama; penghapusan `Message` dicatat di baris 94 |
| 143 | `Settings` | judul kelompok; butir-butir di bawahnya dicatat sendiri |
| 144 | Semua method objek `skin` diganti nama | hanya contoh `getCape()` -> `isCapeEnabled()` yang disebut (dicatat sebagai fakta); nama lama method lain tidak disebut, jadi tidak ditulis |
| 147 | Return value beberapa method menjadi enum (pengantar) | judul kelompok; butir-butir di bawahnya dicatat sendiri |
| 148 | `video.getGraphicsMode()` mengembalikan enum | perubahan perilaku/argumen/tipe kembalian, bukan API yang dihapus atau berganti nama |
| 149 | `video.getClouds()` mengembalikan enum | perubahan perilaku/argumen/tipe kembalian, bukan API yang dihapus atau berganti nama |
| 150 | `video.getParticles()` mengembalikan enum | perubahan perilaku/argumen/tipe kembalian, bukan API yang dihapus atau berganti nama |
| 151 | `chat.getVisibility()` mengembalikan enum | perubahan perilaku/argumen/tipe kembalian, bukan API yang dihapus atau berganti nama |
| 152 | `ChatLib` | judul kelompok; butir-butir di bawahnya dicatat sendiri |
| 153 | `clearChat()` tanpa argumen ID | perubahan perilaku/argumen/tipe kembalian, bukan API yang dihapus atau berganti nama (jumlah argumen ditangani R3 lewat method/4) |
| 155 | `Player` | judul kelompok; butir-butir di bawahnya dicatat sendiri |
| 157 | `getUUID()` mengembalikan `UUID` | perubahan perilaku/argumen/tipe kembalian, bukan API yang dihapus atau berganti nama |
| 158 | `lookingAt()` mengembalikan null | perubahan perilaku/argumen/tipe kembalian, bukan API yang dihapus atau berganti nama |
| 159 | `Player.draw()` menerima objek | perubahan perilaku/argumen/tipe kembalian, bukan API yang dihapus atau berganti nama |
| 160 | `PlayerMP.draw()` menerima objek | perubahan perilaku/argumen/tipe kembalian, bukan API yang dihapus atau berganti nama |
| 161 | `World` | judul kelompok; butir-butir di bawahnya dicatat sendiri |
| 162 | Semua method terkait `Sound` di `World` dihapus | nama method yang dihapus tidak disebut, jadi tidak bisa dijadikan fakta |
| 163 | `getDifficulty()` mengembalikan `Settings.Difficulty?` | perubahan perilaku/argumen/tipe kembalian, bukan API yang dihapus atau berganti nama |
| 166 | `Sound` | judul kelompok; butir-butir di bawahnya dicatat sendiri |
| 167 | Hapus `priority` | opsi di objek konfigurasi konstruktor `Sound`, bukan member kelas |
| 168 | `attenuation` kini jarak; tambah `attenuationType` | perubahan perilaku/argumen/tipe kembalian, bukan API yang dihapus atau berganti nama |
| 169 | `setCategory` menerima `Sound.Category` | perubahan perilaku/argumen/tipe kembalian, bukan API yang dihapus atau berganti nama |
| 170 | `KeyBind.register...()` mengembalikan `KeyBind` | perubahan perilaku/argumen/tipe kembalian, bukan API yang dihapus atau berganti nama |
| 171 | `Display` | judul kelompok; butir-butir di bawahnya dicatat sendiri |
| 173 | `draw()` harus dipanggil manual | perubahan perilaku/argumen/tipe kembalian, bukan API yang dihapus atau berganti nama |
| 174 | `Text` | judul kelompok; butir-butir di bawahnya dicatat sendiri |
| 175 | Tambah warna latar dan alignment | penambahan API, bukan penghapusan |
| 176 | `Image` | judul kelompok; butir-butir di bawahnya dicatat sendiri |
| 177 | Konstruktor deprecated dihapus | konstruktor; kontrak belum punya fakta untuk `new X(...)` |
| 178 | `Renderer`/`Tessellator` | judul kelompok; butir-butir di bawahnya dicatat sendiri |
| 180 | `Renderer.color()` diganti `Renderer.getColor()` | `color()` MASIH ADA dengan arti baru (method('Renderer', color, ...) di methods.pl), jadi tidak boleh ditulis removed_method; perubahan arti tidak bisa dideteksi aturan |
| 182 | `begin()` tidak lagi translate ke kamera | perubahan perilaku/argumen/tipe kembalian, bukan API yang dihapus atau berganti nama |
| 183 | `begin()` menerima `VertexFormat` opsional | perubahan perilaku/argumen/tipe kembalian, bukan API yang dihapus atau berganti nama |
| 184 | `drawString` menerima `color` opsional | perubahan perilaku/argumen/tipe kembalian, bukan API yang dihapus atau berganti nama (jumlah argumen ditangani R3) |
| 185 | `drawPlayer` menerima objek | perubahan perilaku/argumen/tipe kembalian, bukan API yang dihapus atau berganti nama |
| 186 | Argumen `drawMode` `drawLine()` dihapus | perubahan perilaku/argumen/tipe kembalian, bukan API yang dihapus atau berganti nama (jumlah argumen ditangani R3) |
| 187 | Argumen `drawMode` `drawCircle()` dihapus | perubahan perilaku/argumen/tipe kembalian, bukan API yang dihapus atau berganti nama (jumlah argumen ditangani R3) |
| 190 | Rendering `Renderer3d` sebaiknya di `postRenderWorld` | saran, bukan perubahan API |
| 192 | `Gui`/`GuiHandler` | judul kelompok; butir-butir di bawahnya dicatat sendiri |
| 195 | `register...()` mengembalikan `Gui` | perubahan perilaku/argumen/tipe kembalian, bukan API yang dihapus atau berganti nama |
| 196 | Trigger `mouseDragged` tanpa `timeSinceLastClick` | perubahan perilaku/argumen/tipe kembalian, bukan API yang dihapus atau berganti nama |
| 197 | `addButton` mengembalikan ID | perubahan perilaku/argumen/tipe kembalian, bukan API yang dihapus atau berganti nama |
| 198 | Sejumlah method draw di `Gui` dihapus | nama method yang dihapus tidak disebut, jadi tidak bisa dijadikan fakta |
| 199 | `TabList` | judul kelompok; butir-butir di bawahnya dicatat sendiri |
| 202 | Tambah `addName()`, `getList()`, `removeNames()` | penambahan API, bukan penghapusan |
| 203 | `getNames()` mengembalikan list `Name` | perubahan perilaku/argumen/tipe kembalian, bukan API yang dihapus atau berganti nama |
| 204 | Tambah `Name` | penambahan API, bukan penghapusan |
| 205 | `Name` mirip `Scoreboard.Score` | penambahan API, bukan penghapusan |
| 206 | Method `Name` | penambahan API, bukan penghapusan |
| 207 | `Team` | judul kelompok; butir-butir di bawahnya dicatat sendiri |
| 208 | Visibility `Team` mengembalikan enum | perubahan perilaku/argumen/tipe kembalian, bukan API yang dihapus atau berganti nama |
| 209 | Tambah `setColor()` | penambahan API, bukan penghapusan |
| 210 | `Client` | judul kelompok; butir-butir di bawahnya dicatat sendiri |
| 212 | `Server.getPing()` mengembalikan -1 | perubahan perilaku/argumen/tipe kembalian, bukan API yang dihapus atau berganti nama |
| 215 | Provided JS API | judul kelompok; butir-butir di bawahnya dicatat sendiri |
| 216 | `print` dipecah menjadi `print` dan `println` | perubahan perilaku/argumen/tipe kembalian, bukan API yang dihapus atau berganti nama; keduanya ada di global/1 |
