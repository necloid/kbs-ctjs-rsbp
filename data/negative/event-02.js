register("chat", (event) => {
    ChatLib.chat(EventLib.getMessage(event).getUnformattedText());
});
