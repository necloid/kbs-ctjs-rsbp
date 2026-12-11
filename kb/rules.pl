% Rule engine KBS-CTJS.
% Antarmuka utama:  verdict(+Usage, -Status, -Reason, -Replacement, -Rule, -Evidence)
%   Usage    : call(Owner, Member, ArgCount) | trigger(Name) | class_ref(Name)
%              | chain(Trigger, Modifier) | java_access(Target)
%              Owner '?' = tidak diketahui; ArgCount none = akses properti `N.p`, '?' = tidak diketahui
%   Status   : verified | unsupported | unresolved
%   Evidence : list of Fact; sumber tiap Fact diambil lewat source/3
% Format lengkap: docs/CONTRACTS.md. Spesifikasi aturan: rencana proyek bagian 6.

:- dynamic class/1, extends/2, method/4, returns/3, trigger/2, callback_arg/4,
           external_type/1, global/1, removed_class/2, removed_method/3, removed_trigger/2, source/3,
           complete_owner/1, custom_trigger/1, closed_world/1, custom_trigger_class/1.
% Fakta boleh tersebar di beberapa file di kb/facts/.
:- multifile class/1, extends/2, method/4, returns/3, trigger/2, callback_arg/4,
           external_type/1, global/1, removed_class/2, removed_method/3, removed_trigger/2, source/3,
           complete_owner/1, closed_world/1, custom_trigger_class/1.

:- prolog_load_context(directory, Dir), retractall(kbs_dir(_)), assertz(kbs_dir(Dir)).

:- initialization(load_facts).

% Fakta dimuat dari kb/facts/*.pl (relatif terhadap file ini), atau dari pola di env KBS_FACTS
% (dipakai test dengan fakta fixture).
load_facts :-
    style_check(-discontiguous),   % fakta + source/3 sengaja diselang-seling
    (   getenv('KBS_FACTS', Pattern)
    ->  true
    ;   kbs_dir(Dir), atom_concat(Dir, '/facts/*.pl', Pattern)
    ),
    expand_file_name(Pattern, Files),
    forall(member(F, Files), consult(F)).

% Daftar aturan (spesifikasi lengkap: rencana proyek bagian 6):
%   R0  Java.type / paket native / owner tak diketahui / tidak ada aturan -> unresolved
%   R2  kelas/metode/trigger dihapus atau berganti nama            -> unsupported + pengganti akhir
%   R7  identifier global tak dikenal                              -> unsupported (closed world);
%       identifier yang ada di class/1 atau global/1               -> verified
%   R4  trigger bawaan atau custom trigger                         -> verified, selain itu unsupported
%   R5  modifier berantai harus milik kelas trigger                -> verified / unsupported
%   R1  member ada di kelas atau superkelasnya (multi-hop)        -> verified
%   R3  jumlah argumen di luar rentang signature                   -> unsupported
%   R6  member tak dikenal pada owner yang lengkap                 -> unsupported (closed world)
%   R6' member tak dikenal, owner tidak lengkap                    -> unresolved
% Urutan evaluasi (rencana proyek, T20): R0 -> R2 -> R7 -> R4/R5 -> R1/R3 -> R6 -> fallback R0.
% verdict/6 deterministik: aturan pertama yang berlaku menang.

verdict(Usage, Status, Reason, Repl, Rule, Evidence) :-
    rule(Usage, Status, Reason, Repl, Rule, Evidence), !.

% ---------------------------------------------------------------- R0 (awal)
rule(java_access(_), unresolved, java_access, none, 'R0', []).
rule(call(O, _, _), unresolved, unknown_owner, none, 'R0', []) :-
    ( var(O) ; O == '?' ), !.
rule(call(O, _, _), unresolved, external_global, none, 'R0', []) :-
    global(O), \+ is_owner(O), \+ removed_class(O, _).

% ---------------------------------------------------------------- R2
rule(class_ref(C), unsupported, removed_class, Final, 'R2', Ev) :-
    removed_class(C, R),
    replacement_chain(class, C, Final, Ev), R \== C.
rule(call(C, _, _), unsupported, removed_class, Final, 'R2', Ev) :-
    removed_class(C, _),
    replacement_chain(class, C, Final, Ev).
rule(call(C, M, _), unsupported, removed_method, Final, 'R2', Ev) :-
    ancestor(C, A, _),
    removed_method(A, M, _), !,
    replacement_chain(method(A), M, Final, Ev).
rule(trigger(T), unsupported, removed_trigger, Final, 'R2', Ev) :-
    lower(T, TL),
    removed_trigger(TL, _),
    replacement_chain(trigger, TL, Final, Ev).
rule(chain(T, M), unsupported, removed_method, Final, 'R2', Ev) :-
    trigger_class(T, K, _),
    ancestor(K, A, _),
    removed_method(A, M, _), !,
    replacement_chain(method(A), M, Final, Ev).

% ---------------------------------------------------------------- R7
rule(class_ref(C), verified, known_class, none, 'R7', [class(C)]) :-
    class(C), !.
rule(class_ref(C), verified, known_global, none, 'R7', [global(C)]) :-
    global(C), !.
rule(class_ref(C), unsupported, unknown_global, none, 'R7', [closed_world(globals)]) :-
    \+ removed_class(C, _),
    closed_world(globals).

% ---------------------------------------------------------------- R4
rule(trigger(T), verified, builtin_trigger, none, 'R4', [trigger(TL, K)]) :-
    lower(T, TL), trigger(TL, K), !.
rule(trigger(T), verified, custom_trigger, none, 'R4', [custom_trigger(TL)]) :-
    lower(T, TL), custom_trigger(TL), !.
rule(trigger(T), unsupported, unknown_trigger, none, 'R4', [closed_world(triggers)]) :-
    lower(T, TL), \+ removed_trigger(TL, _),
    closed_world(triggers).

% ---------------------------------------------------------------- R5
rule(chain(T, M), Status, Reason, none, 'R5', Ev) :-
    trigger_class(T, K, Ev0), !,
    (   find_member(K, M, Owner, Lo, Hi, Path)
    ->  Status = verified, Reason = modifier_found,
        append([Ev0, Path, [method(Owner, M, Lo, Hi)]], Ev)
    ;   Status = unsupported, Reason = unknown_modifier, Ev = Ev0
    ).

% ---------------------------------------------------------------- R1 / R3
rule(call(C, M, N), Status, Reason, none, Rule, Ev) :-
    find_member(C, M, Owner, Lo, Hi, Path), !,
    (   arg_ok(N, Lo, Hi)
    ->  Status = verified, Reason = member_found, Rule = 'R1',
        append(Path, [method(Owner, M, Lo, Hi)], Ev)
    ;   Status = unsupported, Reason = arg_count(Lo-Hi), Rule = 'R3',
        Ev = [method(Owner, M, Lo, Hi)]
    ).

% ---------------------------------------------------------------- R6 / R6'
rule(call(C, _, _), unsupported, unknown_member, none, 'R6', Ev) :-
    is_owner(C),
    complete_chain(C, Ev), !.
rule(call(C, _, _), unresolved, owner_incomplete, none, 'R6\'', []) :-
    is_owner(C).

% ---------------------------------------------------------------- R0 (fallback)
rule(_, unresolved, no_rule_applies, none, 'R0', []).


% ================================================================ helper

lower(T, TL) :- atom(T), !, downcase_atom(T, TL).
lower(T, T).

is_owner(C) :- ( class(C) ; method(C, _, _, _) ; extends(C, _) ), !.

% ancestor(+C, -A, -Path): A = C atau superkelasnya; Path = rantai fakta extends/2 dari C ke A.
ancestor(C, A, Path) :- ancestor_(C, A, Path, [C]).
ancestor_(C, C, [], _).
ancestor_(C, A, [extends(C, P) | Rest], Seen) :-
    extends(C, P), \+ memberchk(P, Seen),
    ancestor_(P, A, Rest, [P | Seen]).

% find_member(+C, +M, -Owner, -Lo, -Hi, -Path): deklarasi M terdekat (rantai extends terpendek).
find_member(C, M, Owner, Lo, Hi, Path) :-
    findall(L-m(Owner0, Lo0, Hi0, Path0),
            ( ancestor(C, Owner0, Path0), method(Owner0, M, Lo0, Hi0), length(Path0, L) ),
            Found),
    keysort(Found, [_-m(Owner, Lo, Hi, Path) | _]).

arg_ok(N, _, _) :- ( var(N) ; N == '?' ; N == none ), !.   % none = akses properti (rencana proyek bagian 7)
arg_ok(N, Lo, Hi) :- integer(N), N >= Lo, ( Hi == inf -> true ; N =< Hi ).

% complete_chain(+C, -Ev): C dan semua superkelasnya complete_owner; Ev = fakta complete_owner-nya.
complete_chain(C, Ev) :-
    complete_owner(C),
    findall(complete_owner(A), ancestor(C, A, _), Ev0),
    sort(Ev0, Ev),
    forall(member(complete_owner(A), Ev), complete_owner(A)).

% trigger_class(+T, -K, -Ev): kelas trigger untuk nama T (bawaan atau custom).
trigger_class(T, K, [trigger(TL, K)]) :-
    lower(T, TL), trigger(TL, K), !.
trigger_class(T, K, [custom_trigger(TL), custom_trigger_class(K)]) :-
    lower(T, TL), custom_trigger(TL), custom_trigger_class(K), !.

% ================================================================ T22: rantai pengganti

% Satu langkah penggantian per jenis simbol.
replacement_step(class, X, Y, removed_class(X, Y)) :- removed_class(X, Y).
replacement_step(trigger, X, Y, removed_trigger(X, Y)) :- removed_trigger(X, Y).
replacement_step(method(O), X, Y, removed_method(O, X, Y)) :- removed_method(O, X, Y).

% replacement_chain(+Kind, +Start, -Final, -Facts): telusuri pengganti sampai simbol yang tidak
% dihapus, `none`, atau siklus (berhenti di simbol terakhir sebelum berulang).
replacement_chain(Kind, Start, Final, Facts) :-
    replacement_chain_(Kind, Start, [Start], Final, Facts).
replacement_chain_(Kind, X, Seen, Final, [F | Fs]) :-
    replacement_step(Kind, X, Y, F), !,
    (   Y == none
    ->  Final = none, Fs = []
    ;   memberchk(Y, Seen)
    ->  Final = X, Fs = []
    ;   replacement_chain_(Kind, Y, [Y | Seen], Final, Fs)
    ).
replacement_chain_(_, X, _, X, []).

% final_replacement(+Kind, +Start, -Final): Kind = class | trigger | method(Owner).
final_replacement(Kind, Start, Final) :-
    replacement_chain(Kind, Start, Final, _).

% hallucination_type(+Usage, -Type): hanya untuk putusan unsupported.
%   outdated = API pernah ada (fakta removed_*, aturan R2); invented = selain itu.
hallucination_type(Usage, Type) :-
    verdict(Usage, unsupported, _, _, Rule, _),
    ( Rule == 'R2' -> Type = outdated ; Type = invented ).
