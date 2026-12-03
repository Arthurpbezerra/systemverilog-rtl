# Índice dos exercícios

O testbench imprime `RESULTADO: OK` quando os cheques fecham. Padrões de código em `templates/COLINHA.md`. Os módulos foram simulados no laboratório; os scripts da ferramenta não entram neste repositório.

As aulas 01 a 03 são só README em `theory/` (contas e análise CMOS). A partir da aula 04 o que se entrega é HDL nas pastas abaixo.

## Aula 01

| Pasta | Exercício | Tema | Arquivo |
| --- | --- | --- | --- |
| `theory/datasheets_portas_discretas` | 74HC08 e CD74HCT126 | níveis, atraso, consumo | `README.md` |

## Aula 02

| Pasta | Exercício | Tema | Arquivo |
| --- | --- | --- | --- |
| `theory/celulas_cmos` | NOT, NAND, NOR, Q1–Q4 | CMOS, expressão | `README.md` |

## Aula 03

| Pasta | Exercício | Tema | Arquivo |
| --- | --- | --- | --- |
| `theory/nor_tempos_potencia` | tempos e potência da NOR | tpd, tr, tf, fuga | `README.md` |

## Aula 04

| Pasta | Exercício | Tema | Arquivo |
| --- | --- | --- | --- |
| `theory/conversoes_numericas` | bases 2, 8, 10, 16 | conversão | `README.md` |
| `theory/aritmetica_binaria` | quatro contas | complemento de 2 | `README.md` |
| `theory/sintetizavel_vs_nao` | marcar linhas da figura | testbench × design | `README.md` |

## Aulas 05 e 06

| Pasta | Exercício | Tema | Arquivo |
| --- | --- | --- | --- |
| `combinational/conta_votos` | one-hot da popcount | comportamental e portas | `solucao.sv` |
| `combinational/codificador_onehot` | 2 bits para one-hot | `case` | `solucao.sv` |
| `combinational/codificador_3b4b` | tabela 3B-4B | `case` | `solucao.sv` |
| `combinational/somador_subtrator` | soma ou subtração | ULA | `solucao.sv` |
| `combinational/codificador_paridade` | paridade par | XOR de redução | `solucao.sv` |
| `combinational/verificador_paridade` | gera e confere | paridade | `solucao.sv` |
| `combinational/mem_rom` | ROM com CSN | combinacional | `solucao.sv` |
| `combinational/arbitro` | um grant por vez | prioridade | `solucao.sv` |

## Aulas 07 e 08

| Pasta | Exercício | Tema | Arquivo |
| --- | --- | --- | --- |
| `sequential/latch_ff_bloqueante` | latch, FF, `=` e `<=` | experimento | `solucao.sv` |
| `sequential/contador` | conta até `valor_maximo` | registrador + comb | `solucao.sv` |
| `fsm/semaforo_1` | uma via, avanço por pulso | Moore | `solucao.sv` |
| `fsm/detecta_padrao_serial` | padrão `5'b01011` | shift | `solucao.sv` |
| `fsm/sinaleira_cruzamento` | duas ruas por pulso | 4 estados, 2 bits | `solucao.sv` |
| `fsm/semaforo_pedestre` | pedestre sob pedido | 3 estados, 2 bits | `solucao.sv` |

## Aulas 09 e 10

| Pasta | Exercício | Tema | Arquivo |
| --- | --- | --- | --- |
| `fsm/detector_pulsos` | 3 subidas em `a` ou em `b` | borda, pulso de 1 ciclo | `solucao.sv` |
| `fsm/sinaleira_completa` | tempos 20 s, 30 s, 15 s | FSM + contador | `solucao.sv` |
| `protocols/codificador_uart` | serial LSB primeiro | FSM + contador | `solucao.sv` |
| `protocols/decodificador_uart` | recebe o quadro | FSM | `solucao.sv` |
| `fsm/encoder_rotativo` | quadratura e 16 passos | em aberto | `README.md` |

## Protocolos

| Pasta | Exercício | Tema | Arquivo |
| --- | --- | --- | --- |
| `theory/cmos_limitacoes_dinamicas` | atraso e transição em CMOS | texto | `README.md` |
| `protocols/dec_i2c` | start, stop e endereço | serial | `solucao.sv` |
| `protocols/sinaleira2` | tempos X e Y | FSM + contador | `solucao.sv` |

## Convenções

`` `timescale 1ns/10ps ``, próximo estado combinacional, registrador só com `<=` no `posedge`, reset síncrono ativo alto, saída de Moore em bloco separado. O testbench se chama `tb`, segura o reset no começo e gera o clock com atraso.

## Decisões de projeto

- Somador: OP alto é soma.
- 3B-4B: 011 e 111 caem os dois em `1000`.
- Detector serial: padrão `5'b01011`, registrador de 5 bits.
- Sinaleira completa: 30 s na rua 2. Amarelo de 2 s.
- `stop` do `dec_i2c`: pulso na condição de parada, por um ciclo.
- ROM: as quatro primeiras palavras são `000F`, `0009`, `0022` e `001F`.
- Árbitro: prioridade de `req[0]` para `req[3]`.

Não entra no design: `#`, `initial`, `$display`, `$urandom`. Isso fica no testbench. Bloco combinacional incompleto vira latch.
