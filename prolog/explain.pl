% explain.pl - impressão da trilha das regras que contribuíram para o resultado
:- consult('kb.pl').
:- dynamic triggered_rule/1.

clear_trail :- retractall(triggered_rule(_)).

print_trail :-
    write('--- Explicação: regras/condições acionadas ---'), nl,
    ( triggered_rule(_) ->
        print_all_triggers
    ; 
        write('Nenhuma regra registrada.'), nl
    ),
    write('---------------------------------------------'), nl.

print_all_triggers :-
    findall(R, triggered_rule(R), L),
    print_triggers_list(L).

print_triggers_list([]).
print_triggers_list([H|T]) :-
    format('  - ~w~n', [H]),
    print_triggers_list(T).
