register("entityDamage", (entity) => {
    const jarak = entity.distanceTo(Player.getX(), Player.getY(), Player.getZ());
    ChatLib.chat(entity.getEntityName() + " berjarak " + jarak + " blok");
});
