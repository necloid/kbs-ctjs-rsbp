register("playerInteract", (interaction, target, event) => {
    if (interaction.getName() === "AttackEntity") {
        ChatLib.chat("Serang!");
    }
});
