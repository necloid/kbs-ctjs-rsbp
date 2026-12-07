register("chat", (event) => {
    ChatLib.chat(event.message.getUnformattedText());
});
