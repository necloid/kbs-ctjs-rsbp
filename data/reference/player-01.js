register("renderOverlay", (ctx) => {
    const item = Player.getHeldItem();
    if (item !== null) {
        Renderer.drawString(ctx, item.getName(), 5, 5);
    }
});
