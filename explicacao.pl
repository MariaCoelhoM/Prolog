% EXPLICACAO.PL 

:- encoding(utf8).
:- ensure_loaded(library(lists)).

% AUXILIARES GERAIS
% Maior capacidade disponível na frota
encontra_max_capacidade(MaxCap) :-
    findall(C, veiculo(_, C, _, _), Cs),
    (Cs = [] -> MaxCap = 0 ; max_list(Cs, MaxCap)).

% Maior autonomia disponível na frota
encontra_max_autonomia(MaxAut) :-
    findall(A, veiculo(_, _, _, A), As),
    (As = [] -> MaxAut = 0 ; max_list(As, MaxAut)).


% TURNO VÁLIDO
% Verdadeiro se Turno e TurnosPermitidos do pedido
turno_valido(Pedido, Turno) :-
    pedido(Pedido, _, _, _, TurnosPermitidos),
    member(Turno, TurnosPermitidos).

% PRIORIDADE 1 — Existe solução válida → retorna atendível + custo
motivo_falha(Pedido, atendivel(V, M, T, Custo)) :-
    melhor_alocacao_distancia(Pedido, V, M, T, Custo),
    !.

% PRIORIDADE 2 — Falha por PESO
motivo_falha(Pedido, falha_veiculo(peso_excedido, MaxCap, Peso, Sugestao)) :-
    pedido(Pedido, Peso, _, _, _),
    encontra_max_capacidade(MaxCap),
    Peso > MaxCap,
    Sugestao = 'Reduza o peso da carga ou utilize veículo com maior capacidade.',
    !.

% PRIORIDADE 3 — Falha por AUTONOMIA
motivo_falha(Pedido, falha_veiculo(distancia_excedida, MaxAut, Dist, Sugestao)) :-
    pedido(Pedido, _, _, Dist, _),
    encontra_max_autonomia(MaxAut),
    Dist > MaxAut,
    Sugestao = 'A entrega excede a autonomia máxima da frota disponível.',
    !.

% PRIORIDADE 4 — Falha por LICENÇA DE TIPO DE CARGA
motivo_falha(Pedido, falha_licenca(licenca_nao_disponivel, TipoCarga, Sugestao)) :-
    pedido(Pedido, _, TipoCarga, _, _),
    \+ motorista_possui_licenca(_, TipoCarga),
    format(atom(Sugestao),
           'Nenhum motorista possui a licença para tipo "~w".', [TipoCarga]),
    !.

% PRIORIDADE 5 — Todos recursos ocupados
motivo_falha(Pedido, falha_disponibilidade(recursos_ocupados_todos_turnos, Turnos, Sugestao)) :-
    pedido(Pedido, _, _, _, Turnos),
    \+ alocacao_valida(Pedido, _, _, _),
    format(atom(Sugestao),
           'Todos os recursos estão ocupados nos turnos ~w.', [Turnos]),
    !.

% fallback
motivo_falha(_, erro_desconhecido).

% DIAGNÓSTICO DETALHADO POR TURNO
%
% Retorna:
%   - atendivel(V, M, T, C)
%   - turno_fora_janela(...)
%   - sem_veiculo_compativel(...)
%   - sem_motorista_licenca_disponivel(...)
%   - recursos_ocupados(Turno)

% 1 Existe solução nesse turno → retorna a MELHOR (menor custo)
motivo_falha_detalhado(Pedido, Turno, atendivel(Vmin, Mmin, Turno, Cmin)) :-
    setof(C-V-M,
          alocacao_valida_com_custo(Pedido, V, M, Turno, C),
          [Cmin-Vmin-Mmin | _]),
    !.

% 2 Turno inválido
motivo_falha_detalhado(Pedido, Turno, turno_fora_janela(Turno, TurnosPermitidos)) :-
    \+ turno_valido(Pedido, Turno),
    pedido(Pedido, _, _, _, TurnosPermitidos),
    !.

% 3 Sem veículo adequado
motivo_falha_detalhado(Pedido, _, sem_veiculo_compativel(Peso, Dist, Tipo)) :-
    \+ (veiculo(V, _, _, _), veiculo_adequado(V, Pedido)),
    pedido(Pedido, Peso, Tipo, Dist, _),
    !.

% 4 Sem motorista por licença
motivo_falha_detalhado(Pedido, Turno, sem_motorista_licenca_disponivel(TipoCarga)) :-
    \+ (motorista(M, _, _), motorista_adequado(M, Pedido, Turno)),
    pedido(Pedido, _, TipoCarga, _, _),
    \+ motorista_possui_licenca(_, TipoCarga),
    !.

% 5 Motoristas e veículos existem, mas estão ocupados
motivo_falha_detalhado(Pedido, Turno, recursos_ocupados(Turno)) :-
    \+ alocacao_valida(Pedido, _, _, Turno),
    !.

% 6 fallback
motivo_falha_detalhado(_, _, desconhecido).
