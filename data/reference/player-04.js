register("renderOverlay", (ctx) => {
    const x = Math.round(Player.getX());
    const y = Math.round(Player.getY());
    const z = Math.round(Player.getZ());
    const pemain = World.getAllPlayers();
    Renderer.drawString(ctx, "XYZ: " + x + " " + y + " " + z, 5, 5);
    Renderer.drawString(ctx, "Pemain: " + pemain.size(), 5, 15);
});
