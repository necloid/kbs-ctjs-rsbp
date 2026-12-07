// ChatLib.chat di dalam trigger chat memicu trigger yang sama (teramati di CTJS 26.2); abaikan cetakan sendiri.
let printing = false;
register("chat", (event) => {
    if (printing) return;
    printing = true;
    try {
        ChatLib.chat(event.message.getUnformattedText());
    } finally {
        printing = false;
    }
});
