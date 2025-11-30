% MOTORISTAS.PL 

% Um motorista possui uma licença para um tipo de carga
motorista_possui_licenca(M, TipoCarga) :-
    motorista(M, Licencas, _),
    member(TipoCarga, Licencas).

% O motorista está adequado ao pedido (checa licença, turnos e ocupação)
motorista_adequado(M, Pedido, Turno) :-
    motorista(M, _, TurnosDisponiveis),
    motorista_possui_licenca(M, TipoCarga),
    pedido(Pedido, _, TipoCarga, _, TurnosPermitidos),
    
    % Restrições de tempo:
    member(Turno, TurnosPermitidos), % O turno do pedido é permitido
    member(Turno, TurnosDisponiveis), % Motorista trabalha nesse turno
    
    % Restrição de ocupação:
    \+ ocupado(M, Turno). % Motorista não está ocupado