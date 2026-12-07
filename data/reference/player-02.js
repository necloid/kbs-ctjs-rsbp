register("step", () => {
    if (Player.getHP() < 5) {
        ChatLib.chat("&cDarah rendah!");
    }
}).setDelay(1);
