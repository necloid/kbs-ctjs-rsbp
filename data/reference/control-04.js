register("command", (...args) => {
    ChatLib.chat(args.join(" "));
}).setName("ulang");
