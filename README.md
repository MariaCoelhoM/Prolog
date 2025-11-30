# 🚚 Sistema Inteligente de Alocação de Veículos e Motoristas em Prolog  
### ✨ Com Custo / Otimização, Falhas Explicativas e Geração Automática de Relatórios

Este projeto implementa um sistema especialista em **Prolog** para alocar veículos e motoristas a pedidos de transporte, levando em consideração:

- características do veículo (peso, autonomia, tipo de carga),
- licenças e especializações de motoristas,
- disponibilidade por turno,
- diagnósticos detalhados de falhas,
- explicabilidade completa,
- geração automática do arquivo `saida.txt`,
- e uma extensão obrigatória: **seleção da melhor alocação com base no menor custo/distância**.

---

## 📌 **1. Estrutura do Projeto**
### ✔️ O que cada arquivo faz:

| Arquivo | Função |
|--------|--------|
| **principal.pl** | Arquivo principal. Carrega todos os módulos e é usado para executar consultas. |
| **entrada.txt** | Base de fatos: pedidos, veículos, motoristas e ocupação. |
| **veiculos.pl** | Regras e validações relacionadas aos veículos. |
| **motoristas.pl** | Regras e validações relacionadas aos motoristas. |
| **alocacao.pl** | Lógica de alocação, validação e escolha da melhor solução. |
| **explicacao.pl** | Sistema de explicabilidade: motivos de falha e justificativas. |
| **saida.pl** | Gera o arquivo `saida.txt` com diagnósticos formatados. |
| **saida.txt** | Arquivo final contendo os resultados para todos os pedidos. |

---

## 📌 **2. Como Executar o Projeto**

1. Abra o terminal na pasta do projeto.
2. Digite: "swipl" ou "C:\Program Files\swipl\bin\swipl.exe"
3. Carregue o arquivo principal: ?- consult('principal.pl').
4. Gerando a saida.txt: ?- gerar_saida.

## 📌 **3. Consultas Principais**

### 🔹 **1. Verificar todas as alocações possíveis para um pedido**
?- alocacao_valida(p1, Veiculo, Motorista, Turno).
### 🔹 **2. Obter a melhor alocação (menor custo/distância)**
?- melhor_alocacao_distancia(p1, Veiculo, Motorista, Turno, Custo).
### 🔹 **3. Diagnóstico simples de falha**
?- motivo_falha(p2, Motivo).
### 🔹 **4. Diagnóstico detalhado por turno**
?- motivo_falha_detalhado(p3, tarde, Motivo).
### 🔹 **5. Gerar relatório completo**
?- gerar_saida.
Isso cria o arquivo: saida.txt

## 📌 **4. Extensão Obrigatória Implementada**

✔️ **O projeto implementa a extensão de Custo/Distância**, permitindo:

- comparar diferentes soluções,
- identificar a mais econômica,
- justificar a escolha com explicabilidade
Predicado implementado: melhor_alocacao_distancia/5

## 📌 **5. Falhas Explicativas**

O sistema gera explicações claras:

✔️ Por que uma alocação é válida  
✔️ Por que um pedido falha  
✔️ Sugestões de correção  
✔️ Valores atuais vs. valores requeridos  
✔️ Tipo de falha (Veículo, Motorista, Turno)

Exemplos de motivos:

- `falha_veiculo(autonomia_insuficiente, 80, 120, "Escolher veículo com maior autonomia")`
- `falha_disponibilidade(sem_turnos, 0, "Realocar para outro motorista")`
- `atendivel(v2, ricardo, manha, 140)`

---

## 📌 **6. Testes Realizados**

Os seguintes testes foram executados e confirmam o funcionamento correto do sistema:

```prolog
?- alocacao_valida(p1, V, M, T).
?- melhor_alocacao_distancia(p1, V, M, T, Custo).
?- motivo_falha(p2, Motivo).
?- motivo_falha_detalhado(p4, tarde, Motivo).
?- gerar_saida.
?- halt.  (caso queira sair do prolog)
