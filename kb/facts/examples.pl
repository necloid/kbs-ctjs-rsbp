% Contoh fakta untuk memastikan format dan aturan bisa dimuat.
% Semua fakta diverifikasi manual terhadap Synnerz/ctjs. Path relatif terhadap root repo CTJS.
% File fakta hasil ekstraksi (classes.pl, triggers.pl, migration.pl, ...) menyusul.

class('ChatLib').
source(class('ChatLib'), 'src/main/kotlin/com/chattriggers/ctjs/api/message/ChatLib.kt', 20).

method('ChatLib', chat, 1, 1).
source(method('ChatLib', chat, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/message/ChatLib.kt', 31).

class('Renderer').
source(class('Renderer'), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Renderer.kt', 36).

method('Renderer', drawString, 4, 6).
source(method('Renderer', drawString, 4, 6), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Renderer.kt', 514).

class('Renderer3d').
source(class('Renderer3d'), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Renderer3d.kt', 17).

trigger(chat, 'ChatTrigger').
source(trigger(chat, 'ChatTrigger'), 'src/main/kotlin/com/chattriggers/ctjs/engine/Register.kt', 68).

trigger(playerinteract, 'Trigger').
source(trigger(playerinteract, 'Trigger'), 'src/main/kotlin/com/chattriggers/ctjs/engine/Register.kt', 494).

removed_class('Tessellator', 'Renderer3d').
source(removed_class('Tessellator', 'Renderer3d'), 'docs/MIGRATION.md', 179).

removed_method('ChatLib', getChatMessage, 'event.message').
source(removed_method('ChatLib', getChatMessage, 'event.message'), 'docs/MIGRATION.md', 154).

removed_trigger(blockbreak, playerinteract).
source(removed_trigger(blockbreak, playerinteract), 'docs/MIGRATION.md', 74).
