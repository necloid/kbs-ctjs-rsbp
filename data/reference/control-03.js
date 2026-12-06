let aktif = false;

const ping = register("step", () => {
    ChatLib.chat("Ping");
}).setDelay(1).unregister();

register("command", () => {
    aktif = !aktif;
    if (aktif) ping.register();
    else ping.unregister();
}).setName("toggle");
