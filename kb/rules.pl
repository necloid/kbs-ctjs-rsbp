% Rule engine KBS-CTJS.
% Antarmuka utama:  verdict(+Usage, -Status, -Reason, -Replacement, -Rule, -Evidence)
%   Usage    : call(Owner, Member, ArgCount) | trigger(Name) | class_ref(Name)
%              | chain(Trigger, Modifier) | java_access(Target)
%   Status   : verified | unsupported | unresolved
%   Evidence : list of Fact; sumber tiap Fact diambil lewat source/3
% Format lengkap: docs/CONTRACTS.md

:- discontiguous verdict/6.
:- dynamic class/1, extends/2, method/4, returns/3, trigger/2, callback_arg/4,
           global/1, removed_class/2, removed_method/3, removed_trigger/2, source/3,
           complete_owner/1, custom_trigger/1.
% Fakta boleh tersebar di beberapa file di kb/facts/.
:- multifile class/1, extends/2, method/4, returns/3, trigger/2, callback_arg/4,
           global/1, removed_class/2, removed_method/3, removed_trigger/2, source/3,
           complete_owner/1.

:- initialization(load_facts).

load_facts :-
    style_check(-discontiguous),   % fakta + source/3 sengaja diselang-seling
    expand_file_name('kb/facts/*.pl', Files),
    forall(member(F, Files), consult(F)).

% Daftar aturan (spesifikasi lengkap: PROJECT.md bagian 6):
%   R1  member ada di kelas atau superkelasnya (multi-hop)        -> verified
%   R2  kelas/metode/trigger dihapus atau berganti nama            -> unsupported + pengganti
%   R3  jumlah argumen di luar rentang signature                   -> unsupported
%   R4  trigger bawaan atau custom trigger                         -> verified, selain itu unsupported
%   R5  modifier berantai harus milik kelas trigger                -> verified / unsupported
%   R6  member tak dikenal pada owner yang lengkap                 -> unsupported (closed world)
%   R7  identifier global tak dikenal                              -> unsupported (closed world)
%   R0  Java.type / paket native / tidak ada aturan yang berlaku   -> unresolved

% --- Contoh template aturan (R2, kelas dihapus). Aturan lain mengikuti pola ini. ---
verdict(class_ref(C), unsupported, removed_class, Repl, 'R2', [removed_class(C, Repl)]) :-
    removed_class(C, Repl), !.

% TODO R1, R3, R4, R5 ...

% --- Fallback: tidak ada aturan yang bisa memutuskan -> unresolved, bukan salah. ---
verdict(_, unresolved, no_rule_applies, none, 'R0', []).
