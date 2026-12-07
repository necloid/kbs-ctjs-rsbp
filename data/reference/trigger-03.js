register("playerInteract", (interaction, target, event) => {
    if (interaction.getName() === "BreakBlock") {
        ChatLib.chat("Blok hancur!");
    }
});
