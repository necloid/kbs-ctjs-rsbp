// Demo: gerakkan pemain sejauh delta (dx, dz) atau jarak ke arah pandang saat ini.
// Perintah: /gerak [jarak] | /gerak <dx> <dz> | /gerak stop
// Catatan CTJS 26.2: Client.getKeyBindFromDescription mencocokkan KeyMapping.saveString()
// ("key.keyboard.w", dll.), bukan KeyMapping.getName() ("key.forward").

const keyForward = Client.getKeyBindFromDescription("key.keyboard.w");
const keyBack = Client.getKeyBindFromDescription("key.keyboard.s");
const keyLeft = Client.getKeyBindFromDescription("key.keyboard.a");
const keyRight = Client.getKeyBindFromDescription("key.keyboard.d");

const state = {
    active: false,
    startX: 0,
    startZ: 0,
    targetX: 0,
    targetZ: 0,
    ticks: 0,
    maxTicks: 120,
    settling: false,
    settleTicks: 0,
    stallTicks: 0,
    lastX: 0,
    lastZ: 0
};

function releaseKeys() {
    if (keyForward !== null) keyForward.setState(false);
    if (keyBack !== null) keyBack.setState(false);
    if (keyLeft !== null) keyLeft.setState(false);
    if (keyRight !== null) keyRight.setState(false);
}

function stopMove(msg) {
    state.active = false;
    state.settling = false;
    releaseKeys();
    if (msg !== null) {
        ChatLib.chat(msg);
    }
}

register("command", (arg0, arg1) => {
    if (Player.toMC() === null) {
        ChatLib.chat("&c[move-delta] Pemain belum ada di dunia.");
        return;
    }

    if (keyForward === null || keyBack === null || keyLeft === null || keyRight === null) {
        ChatLib.chat("&c[move-delta] KeyBind gerak tidak ditemukan (pastikan tombol gerak W/A/S/D aktif).");
        return;
    }

    if (arg0 !== undefined && String(arg0).toLowerCase() === "stop") {
        stopMove("&e[move-delta] Gerak dihentikan.");
        return;
    }

    let dx = 0;
    let dz = 0;

    if (arg0 === undefined || arg1 === undefined) {
        const dist = arg0 === undefined ? 5 : parseFloat(arg0);
        if (isNaN(dist)) {
            ChatLib.chat("&c[move-delta] Pakai: /gerak [jarak] | /gerak <dx> <dz> | /gerak stop");
            return;
        }
        const rad = (Player.getYaw() * Math.PI) / 180;
        dx = -Math.sin(rad) * dist;
        dz = Math.cos(rad) * dist;
    } else {
        dx = parseFloat(arg0);
        dz = parseFloat(arg1);
        if (isNaN(dx) || isNaN(dz)) {
            ChatLib.chat("&c[move-delta] Pakai: /gerak [jarak] | /gerak <dx> <dz> | /gerak stop");
            return;
        }
    }

    const total = Math.sqrt(dx * dx + dz * dz);
    if (total < 0.05) {
        ChatLib.chat("&e[move-delta] Delta terlalu kecil (< 0.05 blok).");
        return;
    }

    releaseKeys();
    state.startX = Player.getX();
    state.startZ = Player.getZ();
    state.targetX = state.startX + dx;
    state.targetZ = state.startZ + dz;
    state.ticks = 0;
    state.maxTicks = Math.max(80, Math.ceil(total * 15) + 40);
    state.settling = false;
    state.settleTicks = 0;
    state.stallTicks = 0;
    state.lastX = state.startX;
    state.lastZ = state.startZ;
    state.active = true;

    ChatLib.chat("&a[move-delta] Bergerak delta (" + dx.toFixed(2) + ", " + dz.toFixed(2) + ")...");
}).setName("gerak", true);

register("tick", () => {
    if (!state.active) return;

    if (Player.toMC() === null) {
        stopMove(null);
        return;
    }

    if (Client.currentGui.get() !== null) {
        releaseKeys();
        state.ticks++;
        if (state.ticks > state.maxTicks) {
            stopMove("&c[move-delta] Timeout saat GUI terbuka.");
        }
        return;
    }

    state.ticks++;
    if (state.ticks > state.maxTicks) {
        stopMove("&c[move-delta] Timeout setelah " + state.ticks + " ticks.");
        return;
    }

    const px = Player.getX();
    const pz = Player.getZ();
    const rx = state.targetX - px;
    const rz = state.targetZ - pz;
    const dist = Math.sqrt(rx * rx + rz * rz);
    const mx = Player.getMotionX();
    const mz = Player.getMotionZ();
    const speed = Math.sqrt(mx * mx + mz * mz);

    if (state.settling) {
        releaseKeys();
        state.settleTicks++;
        if (speed < 0.02 || state.settleTicks >= 10) {
            if (dist <= 0.50 || state.settleTicks >= 10) {
                const actualDx = px - state.startX;
                const actualDz = pz - state.startZ;
                stopMove("&a[move-delta] Selesai! Aktual: (" + actualDx.toFixed(2) + ", " + actualDz.toFixed(2) + "), sisa: " + dist.toFixed(2));
            } else {
                state.settling = false;
                state.settleTicks = 0;
            }
        }
        return;
    }

    if (dist <= 0.30) {
        releaseKeys();
        state.settling = true;
        state.settleTicks = 0;
        return;
    }

    state.stallTicks++;
    if (state.stallTicks >= 20) {
        const moved = Math.sqrt((px - state.lastX) * (px - state.lastX) + (pz - state.lastZ) * (pz - state.lastZ));
        state.lastX = px;
        state.lastZ = pz;
        state.stallTicks = 0;
        if (moved < 0.05) {
            stopMove("&c[move-delta] Terhalang/stalled, dihentikan.");
            return;
        }
    }

    const rad = (Player.getYaw() * Math.PI) / 180;
    const fx = -Math.sin(rad);
    const fz = Math.cos(rad);
    const localForward = rx * fx + rz * fz;
    const localRight = rx * (-fz) + rz * fx;
    const deadband = 0.15;

    if (keyForward !== null) keyForward.setState(localForward > deadband);
    if (keyBack !== null) keyBack.setState(localForward < -deadband);
    if (keyRight !== null) keyRight.setState(localRight > deadband);
    if (keyLeft !== null) keyLeft.setState(localRight < -deadband);
});

register("gameUnload", () => {
    stopMove(null);
});
