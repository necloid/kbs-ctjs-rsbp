% Rule engine KBS-CTJS.
% Antarmuka utama:  verdict(+Usage, -Status, -Reason, -Replacement, -Rule, -Evidence)
%   Usage    : call(Owner, Member, ArgCount) | trigger(Name) | class_ref(Name) | chain(Trigger, Modifier)
%   Status   : verified | unsupported | unresolved
%   Evidence : list of Fact; sumber tiap Fact diambil lewat source/3
% Format lengkap: docs/CONTRACTS.md

:- discontiguous verdict/6.
:- dynamic class/1, extends/2, method/4, returns/3, trigger/2, callback_arg/4,
           global/1, removed_class/2, removed_method/3, removed_trigger/2, source/3.
% Fakta boleh tersebar di beberapa file di kb/facts/.
:- multifile class/1, extends/2, method/4, returns/3, trigger/2, callback_arg/4,
           global/1, removed_class/2, removed_method/3, removed_trigger/2, source/3.

:- initialization(load_facts).

load_facts :-
    style_check(-discontiguous),   % fakta + source/3 sengaja diselang-seling
    expand_file_name('kb/facts/*.pl', Files),
    forall(member(F, Files), consult(F)).

% Daftar aturan yang direncanakan (lihat proposal bagian 5):
%   R1  pewarisan: metode diwarisi dari superkelas (multi-hop)
%   R2  kelas/metode dihapus atau berganti nama -> unsupported + pengganti
%   R3  jumlah argumen di luar rentang signature -> unsupported
%   R4  nama trigger harus bawaan atau custom trigger -> selain itu unsupported/unresolved
%   R5  modifier yang dirantai harus milik kelas trigger
%   R6  akses di luar KB (Java.type, dll.) -> unresolved
%   R7  (opsional) aturan domain, mis. operasi berat di trigger render -> warning

% --- Contoh template aturan (R2, kelas dihapus). Aturan lain mengikuti pola ini. ---
verdict(class_ref(C), unsupported, removed_class, Repl, 'R2', [removed_class(C, Repl)]) :-
    removed_class(C, Repl), !.

% TODO R1, R3, R4, R5 ...

% --- Fallback: tidak ada aturan yang bisa memutuskan -> unresolved, bukan salah. ---
verdict(_, unresolved, no_rule_applies, none, 'R6', []).
