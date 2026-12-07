// ChatLib.chat diabaikan selama pemain belum ada (TextComponent.chat), jadi pesan ditunda sampai tick berikutnya.
let pending = false;
register("worldLoad", () => {
    pending = true;
});
register("tick", () => {
    if (pending && Player.toMC() !== null) {
        pending = false;
        ChatLib.chat("&aModul aktif");
    }
});
