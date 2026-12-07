const panel = new Text("", 10, 10);

register("renderOverlay", (ctx) => {
    panel.setString("Nama: " + Player.getName());
    panel.draw(ctx);
});
