% kb.pl - Base de conhecimento (parâmetros, faixas e domínios)
:- dynamic corrida/5.   % corrida(Id, Km, DurMin, Hour, Region)
:- dynamic triggered_rule/1. % para explicar regras usadas

% Parâmetros de preço (podem ser alterados)
base_fare(2.00).        % preço base por corrida (R$)
price_per_km(0.80).     % por km
price_per_min(0.15).    % por minuto
service_fee(1.00).      % taxa fixa
% Multiplicadores por região
region_multiplier(central, 1.10).
region_multiplier(peripheral, 1.00).
% Horários de pico (faixa inclusive)
peak_hour(6).
peak_hour(7).
peak_hour(8).
peak_hour(17).
peak_hour(18).
peak_hour(19).
% Regras de invariantes
min_total(0.0).
