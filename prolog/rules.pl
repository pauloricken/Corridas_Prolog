:- encoding(utf8).
:- module(rules, [calcular_corrida/5, explicar_regras/1]).
:- dynamic fired/1.

/* ===============================================
   Regras de Negócio
   =============================================== */

calcular_corrida(Id, Distancia, Duracao, Hora, Regiao) :-
    retractall(fired(_)),
    Base is 5.0,
    CustoKM is Distancia * 0.8,
    CustoMin is Duracao * 0.2,

    % Regra: horário de pico
    ( Hora >= 18 ; Hora < 6 ->
        MultTempo = 1.2, assertz(fired('r1 - horário de pico (20% extra)'))
    ;   MultTempo = 1.0, assertz(fired('r1 - horário normal'))
    ),

    % Regra: região
    ( Regiao = "central" ->
        MultReg = 1.1, assertz(fired('r2 - região central (10% extra)'))
    ;   Regiao = "periferica" ->
        MultReg = 1.0, assertz(fired('r2 - região periférica (normal)'))
    ;   MultReg = 1.0, assertz(fired('r2 - região não especificada'))
    ),

    Subtotal is (Base + CustoKM + CustoMin) * MultTempo * MultReg,
    TaxaServico is 0.5,
    Total is Subtotal + TaxaServico,

    % Outras regras
    assertz(fired('r3 - tarifa base aplicada')),
    assertz(fired('r4 - custo por km calculado')),
    assertz(fired('r5 - custo por minuto calculado')),
    assertz(fired('r6 - taxa de serviço incluída')),
    assertz(fired('r7 - subtotal finalizado')),
    (Distancia >= 5 -> assertz(fired('r8 - corrida longa')); assertz(fired('r8 - corrida curta'))),

    nl, format("Resultado: Total da corrida ~w = R$~2f~n", [Id, Total]).

explicar_regras(_) :-
    writeln("--- Explicação: regras/condições acionadas ---"),
    forall(fired(R), format("  - ~w~n", [R])),
    writeln("---------------------------------------------").
