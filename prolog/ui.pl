:- encoding(utf8).
:- module(ui, [menu/0]).

:- use_module(library(readutil)).
:- dynamic corrida/6.
:- dynamic explicacao/2.

/* ===============================================
   Sistema de Log de Corridas - Paulo Ricken & Josué Maas 
   -----------------------------------------------
   Interface principal e regras de cálculo do valor
   =============================================== */

% Exibe o menu inicial do sistema e lê a opção do usuário
menu :-
    nl, nl,
    write('============================================='), nl,
    write(' Sistema de Log de Corridas - Paulo Ricken & Josué Maas'), nl,
    write('============================================='), nl, nl,
    write('Opções:'), nl,
    write('1) Executar consulta (registrar corrida e calcular)'), nl,
    write('2) Sair'), nl,
    write('Escolha: '),
    read_line_to_string(user_input, OpcaoStr),
    (OpcaoStr = "1" -> executar(1)
    ; OpcaoStr = "2" -> executar(2)
    ; executar(_)).

% Controla a execução de acordo com a escolha do usuário
executar(1) :-
    registrar_corrida,   % Registra uma nova corrida
    menu.
executar(2) :-
    nl, write('Saindo do sistema... Até logo!'), nl.
executar(_) :-
    nl, write('Opção inválida! Tente novamente.'), nl,
    menu.

% Lê os dados da corrida e aciona o cálculo do preço total
registrar_corrida :-
    proximo_id(Id),  % Gera um identificador sequencial para a corrida
    format('Registrando corrida id ~w~n', [Id]),

    write('Distância em km (ex.: 3.5): '),
    read_line_to_string(user_input, DStr),
    number_string(Distancia, DStr),

    write('Duração em minutos (ex.: 12): '),
    read_line_to_string(user_input, TStr),
    number_string(Duracao, TStr),

    write('Hora de início (0-23): '),
    read_line_to_string(user_input, HStr),
    number_string(HoraInicio, HStr),

    write('Região (central/periferica): '),
    read_line_to_string(user_input, RegiaoStr),
    string_lower(RegiaoStr, RegiaoLower),

    calcular_preco(Id, Distancia, Duracao, HoraInicio, RegiaoLower, Total),
    format('~nResultado: Total da corrida ~w = R$~2f~n', [Id, Total]),
    explicar_regras(Id).

% Determina o próximo ID baseado na quantidade de corridas já registradas
proximo_id(Id) :-
    findall(I, corrida(I, _, _, _, _, _), Lista),
    length(Lista, N),
    Id is N + 1.

% Calcula o valor total da corrida aplicando regras de horário, região e distância
calcular_preco(Id, Distancia, Duracao, Hora, Regiao, TotalFinal) :-
    Base is 5.0,                       % Tarifa base
    PrecoKm is Distancia * 1.5,        % Custo variável por km
    PrecoMinuto is Duracao * 0.20,     % Custo variável por minuto

    % Regra de horário: noturno recebe acréscimo
    (Hora >= 6, Hora =< 22 ->
        FatorHorario = 1.0, Regras1 = [r1 - 'horário normal']
    ;
        FatorHorario = 1.25, Regras1 = [r1 - 'horário noturno (+25%)']
    ),

    % Regra de região: central tem acréscimo de 10%
    (Regiao == "central" ->
        FatorRegiao = 1.10, Regras2 = [r2 - 'região central (10% extra)']
    ;
        FatorRegiao = 1.0, Regras2 = [r2 - 'região periférica (sem acréscimo)']
    ),

    % Soma dos componentes com fatores de ajuste
    Subtotal is (Base + PrecoKm + PrecoMinuto) * FatorHorario * FatorRegiao,
    TaxaServico is 2.0,
    Total is Subtotal + TaxaServico,

    % Regra adicional: corrida longa (mais de 8 km)
    (Distancia > 8 ->
        Regras3 = [r8 - 'corrida longa']
    ;
        Regras3 = []
    ),

    % Concatena todas as regras aplicadas nesta corrida
    append([Regras1, Regras2, [r3 - 'tarifa base aplicada',
                               r4 - 'custo por km calculado',
                               r5 - 'custo por minuto calculado',
                               r6 - 'taxa de serviço incluída',
                               r7 - 'subtotal finalizado'], Regras3], RegrasTotais),

    % Armazena os resultados no banco de fatos dinâmicos
    asserta(corrida(Id, Distancia, Duracao, Hora, Regiao, Total)),
    asserta(explicacao(Id, RegrasTotais)),
    TotalFinal is Total.

% Exibe ao usuário as regras que influenciaram o cálculo da corrida
explicar_regras(Id) :-
    explicacao(Id, Regras),
    write('--- Explicação: regras/condições acionadas ---'), nl,
    listar_regras(Regras),
    write('---------------------------------------------'), nl.

% Percorre a lista de regras aplicadas e exibe cada uma
listar_regras([]).
listar_regras([Codigo - Texto | T]) :-
    format('  - ~w - ~w~n', [Codigo, Texto]),
    listar_regras(T).
