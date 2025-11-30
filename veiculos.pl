% VEICULOS.PL 
:- ensure_loaded(library(lists)). % Necessário para member/2

% AUXILIAR: Compatibilidade de Tipo de Carga
% Um veículo 'comum' pode transportar qualquer tipo de carga.
tipo_compativel(comum, _).

% Um veículo especializado (refrigerado, perigoso)
tipo_compativel(TipoV, TipoP) :-
    member(TipoV, [refrigerado, perigoso]),
    TipoV = TipoP.

% PREDICADO PRINCIPAL
% veiculo_adequado(V, Pedido)
% Verifica se o veículo atende aos requisitos do pedido (Capacidade, Alcance, Tipo).
veiculo_adequado(V, Pedido) :-
    % Obtém as características do veículo
    veiculo(V, Capacidade, TipoV, Autonomia),
    % Obtém os requisitos do pedido
    pedido(Pedido, Peso, TipoP, Distancia, _),
    
    % 1. Capacidade de Carga
    Peso =< Capacidade,
    
    % 2. Autonomia (Alcance)
    Distancia =< Autonomia,
    
    % 3. Compatibilidade de Tipo
    tipo_compativel(TipoV, TipoP).