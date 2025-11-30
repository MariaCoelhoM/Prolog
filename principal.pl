% PRINCIPAL.PL 

:- encoding(utf8).

% CARREGAMENTO DOS MÓDULOS
:- consult('entrada.txt').
:- consult('explicacao.pl').
:- consult('alocacao.pl').
:- consult('veiculos.pl').
:- consult('motoristas.pl').
:- consult('saida.pl').

% Para evitar warnings sobre fatos descontinuados
:- discontiguous pedido/5.
:- discontiguous ocupado/2.

