register("entityDamage", (entity) => {
    const jarak = entity.distanceTo(Player.getX(), Player.getY(), Player.getZ());
    ChatLib.chat(entity.getName() + " berjarak " + jarak.toFixed(1) + " blok");
});
