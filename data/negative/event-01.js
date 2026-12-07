register("chat", (event) => {
    if (ChatLib.getChatMessage(event).includes("iklan")) {
        cancel(event);
    }
});
