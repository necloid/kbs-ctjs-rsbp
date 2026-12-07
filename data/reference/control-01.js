let ticks = 0;

register("worldLoad", () => {
    ticks = 0;
});

register("tick", () => {
    ticks++;
    if (ticks % 100 === 0) {
        ChatLib.chat("Tick: " + ticks);
    }
});
