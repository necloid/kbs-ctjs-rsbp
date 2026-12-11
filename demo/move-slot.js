// Demo: memindahkan atau menukar item antar slot pada container yang sedang dibuka.
// Perintah: /pindahslot [dari] [ke] | /pindahslot stop
// Default tanpa argumen: slot 9 -> slot 36 (slot kiri-atas inventory -> hotbar 1 di inventory survival).

const state = {
    stage: "idle",
    from: 9,
    to: 36,
    ticks: 0,
    destHadItem: false,
    itemName: ""
};

register("command", (arg0, arg1) => {
    if (arg0 !== undefined && String(arg0).toLowerCase() === "stop") {
        state.stage = "idle";
        ChatLib.chat("&e[move-slot] Dibatalkan.");
        return;
    }

    let from = 9;
    let to = 36;

    if (arg0 !== undefined || arg1 !== undefined) {
        from = parseInt(arg0, 10);
        to = parseInt(arg1, 10);
        if (isNaN(from) || isNaN(to) || from < 0 || to < 0) {
            ChatLib.chat("&c[move-slot] Pakai: /pindahslot [dari] [ke] (contoh: /pindahslot 9 36)");
            return;
        }
    }

    state.from = from;
    state.to = to;
    state.ticks = 0;
    state.destHadItem = false;
    state.itemName = "";
    state.stage = "wait_gui";

    ChatLib.chat("&e[move-slot] Buka inventory (E) atau chest untuk memindahkan slot " + from + " -> " + to + ".");
}).setName("pindahslot", true);

register("tick", () => {
    if (state.stage === "idle") return;

    const container = Player.getContainer();

    if (state.stage === "wait_gui") {
        if (container === null) {
            state.ticks++;
            if (state.ticks > 600) {
                state.stage = "idle";
                ChatLib.chat("&c[move-slot] Timeout menunggu GUI dibuka.");
            }
            return;
        }
        state.stage = "settle";
        state.ticks = 0;
        return;
    }

    if (container === null) {
        state.stage = "idle";
        ChatLib.chat("&c[move-slot] GUI ditutup sebelum perpindahan selesai.");
        return;
    }

    if (state.stage === "settle") {
        state.ticks++;
        if (state.ticks < 3) return;

        const size = container.getSize();
        if (state.from >= size || state.to >= size) {
            state.stage = "idle";
            ChatLib.chat("&c[move-slot] Slot di luar batas container (0.." + (size - 1) + ").");
            return;
        }
        if (state.from === state.to) {
            state.stage = "idle";
            ChatLib.chat("&e[move-slot] Slot asal dan tujuan sama (" + state.from + ").");
            return;
        }

        const srcItem = container.getStackInSlot(state.from);
        if (srcItem === null) {
            state.stage = "idle";
            ChatLib.chat("&c[move-slot] Slot " + state.from + " kosong.");
            return;
        }

        const dstItem = container.getStackInSlot(state.to);
        state.destHadItem = dstItem !== null;
        state.itemName = srcItem.getName();

        container.click(state.from, false, "LEFT");
        state.stage = "place";
        state.ticks = 0;
        return;
    }

    if (state.stage === "place") {
        state.ticks++;
        if (state.ticks < 2) return;

        container.click(state.to, false, "LEFT");
        if (state.destHadItem) {
            state.stage = "finish_swap";
            state.ticks = 0;
        } else {
            ChatLib.chat("&a[move-slot] Memindahkan " + state.itemName + " &adari slot " + state.from + " -> " + state.to + ".");
            state.stage = "idle";
        }
        return;
    }

    if (state.stage === "finish_swap") {
        state.ticks++;
        if (state.ticks < 2) return;

        container.click(state.from, false, "LEFT");
        ChatLib.chat("&a[move-slot] Menukar slot " + state.from + " <-> " + state.to + ".");
        state.stage = "idle";
    }
});
