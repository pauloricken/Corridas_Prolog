:- encoding(utf8).
:- module(main, [main/0]).

/* ===============================================
   Sistema de Log de Corridas - Paulo Ricken & Josué Maas 
   -----------------------------------------------
   Arquivo principal: carrega os módulos e exibe o menu
   =============================================== */

:- [ui].

main :-
    menu.

% Inicializa automaticamente o sistema ao carregar [main].
:- initialization(main, main).
