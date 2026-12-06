register("guiMouseClick", (x, y, button, pressed, gui, event) => {
    if (!pressed) {
        ChatLib.chat("Tombol mouse " + button + " dilepas");
    }
});
