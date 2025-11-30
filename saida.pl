% SAIDA.PL 

:- encoding(utf8).

% AUXILIAR: 
% SUCESSO - COM CUSTO 
formatar_motivo(atendivel(V, M, T, Custo), Pedido, LinhaFormatada) :-
    format(atom(LinhaFormatada), 'Pedido ~w: SUCESSO: Alocada a ~w com motorista ~w no turno ~w (Custo/Distância: ~w km)', [Pedido, V, M, T, Custo]).

% FALHA - VEÍCULO (Peso/Autonomia)
formatar_motivo(falha_veiculo(Motivo, ValorAtual, ValorRequerido, Sugestao), Pedido, LinhaFormatada) :-
    format(atom(LinhaFormatada), 'Pedido ~w: FALHA: Veículo - ~w (Atual: ~w | Requerido: ~w). Sugestão: ~w', 
           [Pedido, Motivo, ValorAtual, ValorRequerido, Sugestao]).

% FALHA - LICENÇA
formatar_motivo(falha_licenca(Motivo, TipoCarga, Sugestao), Pedido, LinhaFormatada) :-
    format(atom(LinhaFormatada), 'Pedido ~w: FALHA: Motorista/Licença - ~w (Carga: ~w). Sugestão: ~w', 
           [Pedido, Motivo, TipoCarga, Sugestao]).

% FALHA - DISPONIBILIDADE (Ocupação Total)
formatar_motivo(falha_disponibilidade(Motivo, TurnosRequeridos, Sugestao), Pedido, LinhaFormatada) :-
    format(atom(LinhaFormatada), 'Pedido ~w: FALHA: Disponibilidade - ~w (Turnos Livres: ~w). Sugestão: ~w', 
           [Pedido, Motivo, TurnosRequeridos, Sugestao]).

% ERRO DESCONHECIDO
formatar_motivo(erro_desconhecido, Pedido, LinhaFormatada) :-
    format(atom(LinhaFormatada), 'Pedido ~w: FALHA: Erro desconhecido no diagnóstico.', [Pedido]).


% PREDICADO PRINCIPAL: gerar_saida
gerar_saida :-
    findall(P, pedido(P,_,_,_,_), ListaPedidos),
    open('saida.txt', write, FluxoSaida, [encoding(utf8)]),
    
    forall(
        member(Pedido, ListaPedidos),
        (
            motivo_falha(Pedido, MotivoDetalhado),
            formatar_motivo(MotivoDetalhado, Pedido, LinhaFormatada),
            
            write(FluxoSaida, LinhaFormatada),
            nl(FluxoSaida) 
        )
    ),
    
    close(FluxoSaida),
    writeln('Arquivo saida.txt gerado com sucesso!').