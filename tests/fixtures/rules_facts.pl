% Fakta fixture untuk tests/test_rules.py (T20/T22). BUKAN KB asli; nama meniru CTJS agar mudah dibaca.
% Dimuat lewat env KBS_FACTS, sehingga kb/facts/*.pl tidak ikut dimuat.

% --- kelas, global, closed world
class('ChatLib').
class('Renderer').
class('Renderer3d').
class('Entity').
class('LivingEntity').
class('PlayerMP').
class('Item').
class('NewC').
global(register).
global('Java').
global('ArrayList').
closed_world(globals).
closed_world(triggers).
custom_trigger_class('RegularTrigger').

% --- member
method('ChatLib', chat, 1, 1).
method('ChatLib', editChat, 1, inf).
method('Renderer', drawString, 4, 6).
method('Entity', getPos, 0, 0).
method('Entity', getRiders, 0, 0).
method('LivingEntity', getHP, 0, 0).
method('PlayerMP', getPing, 0, 0).
method('Item', getName, 0, 0).
method('Base', getId, 0, 0).
extends('LivingEntity', 'Entity').
extends('PlayerMP', 'LivingEntity').
extends('Item', 'Base').
complete_owner('ChatLib').
complete_owner('Entity').
complete_owner('LivingEntity').
complete_owner('Item').          % parent Base tidak complete -> R6 tidak boleh berlaku

% --- trigger
trigger(chat, 'ChatTrigger').
trigger(step, 'StepTrigger').
trigger(playerinteract, 'EventTrigger').
trigger(packetreceived, 'PacketTrigger').
extends('ChatTrigger', 'Trigger').
extends('StepTrigger', 'Trigger').
extends('EventTrigger', 'Trigger').
extends('RegularTrigger', 'Trigger').
extends('PacketTrigger', 'ClassFilterTrigger').
extends('ClassFilterTrigger', 'Trigger').
method('Trigger', setPriority, 1, 1).
method('ChatTrigger', setCriteria, 1, 1).
method('StepTrigger', setDelay, 1, 1).
method('ClassFilterTrigger', setFilteredClass, 1, 1).

% --- migrasi
removed_class('Tessellator', 'Renderer3d').
removed_class('OldA', 'OldB').          % rantai 2 langkah: OldA -> OldB -> NewC
removed_class('OldB', 'NewC').
removed_class('CycX', 'CycY').          % siklus
removed_class('CycY', 'CycX').
removed_class('GoneClass', none).
removed_method('ChatLib', getChatMessage, 'event.message').
removed_method('Entity', getRider, getRiders).
removed_method('Entity', oldName, midName).   % rantai method: oldName -> midName -> getPos
removed_method('Entity', midName, getPos).
removed_method('ClassFilterTrigger', setPacketClass, setFilteredClass).
removed_trigger(blockbreak, playerinteract).
removed_trigger(oldtrig, midtrig).       % rantai trigger: oldtrig -> midtrig -> step
removed_trigger(midtrig, step).
removed_trigger(renderhand, none).
