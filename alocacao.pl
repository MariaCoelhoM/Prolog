
% ALOCACAO.PL
:- ensure_loaded(library(lists)).

% AUXILIAR: Encontra alocações válidas junto com a distância (custo)
alocacao_valida_com_custo(Pedido, V, M, T, Distancia) :-
    pedido(Pedido, _, _, Distancia, _), % Pega a distância do pedido (é o nosso custo)
    veiculo(V, _, _, _),
    motorista(M, _, _),
    
    % Restrições do Veículo
    veiculo_adequado(V, Pedido),
    
    % Restrições do Motorista e Turno
    motorista_adequado(M, Pedido, T),
    
    % Restrições de Ocupação
    \+ ocupado(V, T),
    \+ ocupado(M, T).


% PREDICADO PRINCIPAL: Encontra a melhor alocação (menor distância/custo)
melhor_alocacao_distancia(Pedido, V, M, T, Distancia) :-
    % setof(Custo-V-M-T, Meta, ListaOrdenada)
    setof(D-V_sol-M_sol-T_sol,
          alocacao_valida_com_custo(Pedido, V_sol, M_sol, T_sol, D),
          [Distancia-V-M-T|_] % Pega o primeiro (menor Distancia)
         ).

% Predicado alocacao_valida
alocacao_valida(Pedido, V, M, T) :-
    alocacao_valida_com_custo(Pedido, V, M, T, _).