register("playerInteract", (interaction, target, event) => {
    if (interaction.getName() === "AttackBlock") {
        ChatLib.chat("Blok dipukul!");
    }
});
