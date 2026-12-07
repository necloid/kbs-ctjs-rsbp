% Fakta closed-world untuk R4 dan R7 (T20). Ditulis manual; setiap baris dicek ke vendor/ctjs.
% Alasan sahnya closed world: rencana proyek bagian 6.1.

% R4: register(name) me-lowercase nama, mencari di trigger bawaan lalu custom trigger, selain itu
% melempar NoSuchMethodException (Register.kt 28-37). Sumber menunjuk awal fungsi register.
closed_world(triggers).
source(closed_world(triggers), 'src/main/kotlin/com/chattriggers/ctjs/engine/Register.kt', 28).

% R7: semua global JS milik CTJS didefinisikan di prologue moduleProvidedLibs.js (loadClass dan global.*),
% yang dibuka di baris 1 sebagai (function(global) { ... }).
closed_world(globals).
source(closed_world(globals), 'src/main/resources/assets/ctjs/js/moduleProvidedLibs.js', 1).

% Trigger custom (createCustomTrigger) selalu didaftarkan sebagai RegularTrigger (Register.kt 35).
custom_trigger_class('RegularTrigger').
source(custom_trigger_class('RegularTrigger'), 'src/main/kotlin/com/chattriggers/ctjs/engine/Register.kt', 35).
