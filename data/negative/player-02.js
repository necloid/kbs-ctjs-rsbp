register("step", () => {
    if (Player.getHealth() < 5) {
        ChatLib.chat("&cDarah rendah!");
    }
}).setDelay(1);
