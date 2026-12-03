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
| `theory/celulas_cmos_gpdk045` | NOT, NAND, NOR, Q1–Q4 | CMOS, expressão | `README.md` |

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
| `combinational/mux2_xcelium` | instanciar mux | Xcelium, célula | `tb_mux2_xcelium.sv` |
| `combinational/sistema_x` | `X==4'b1001` | comparador fixo | `solucao.sv` |
| `combinational/sistema_y` | `X==REF` | comparador | `solucao.sv` |
| `combinational/meu_primeiro_mux8x1` | mux 8 para 1 | sete MX2X1HVT | `solucao.sv` |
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

## Prova passada

| Pasta | Exercício | Tema | Arquivo |
| --- | --- | --- | --- |
| `theory/cmos_limitacoes_dinamicas` | questão 1, parte 1 | texto | `README.md` |
| `protocols/dec_i2c` | questão 2, parte 1 | start/stop e endereço | `solucao.sv` |
| `protocols/sinaleira2` | parte 2 | tempos X e Y | `solucao.sv` |

## Padrão da prova

A parcial 1 teve duas sessões.

Parte 1. Um texto sobre atraso e transição em CMOS (aula 03). Um módulo SystemVerilog com nome imposto, reset ativo alto, relógio rápido e uma máquina que acompanha um protocolo serial: detectar condição dos dois fios, amostrar bits no flanco, pulso de um ciclo na saída. Testbench junto.

Parte 2. Só HDL, compilável no Xcelium. Máquina de estados de sinaleira com tempos em ciclos de um clock de 1 Hz, amarelo antes do vermelho, no máximo um verde, pedido de pedestre, e um testbench curto. Pesos daquela folha: interface 1, máquina 3, tempos 3, saídas 2, testbench 1. Os slides das aulas 07 e 09 dizem que a avaliação seguinte parece os exercícios feitos em aula.

O que se repete no código do professor: `` `timescale 1ns/10ps ``, próximo estado combinacional, registrador só com `<=` no `posedge`, reset síncrono ativo alto, saída de Moore em bloco separado, testbench chamado `tb` com reset no começo e clock em `#10ns`.

## Decisões em que o slide não fecha sozinho

- Somador: o slide e o comentário do professor pedem OP alto = soma. O ternário em `meu_somador_subtrator.sv` está invertido. A solução segue o slide.
- 3B-4B: na figura, 011 e 111 caem os dois em `1000`.
- Mux 8x1: `A` tem 4 bits para 8 dados. `A[3]` alto força saída 0.
- Detector serial da aula: a constante escrita é `5'b01011`. O arquivo de aula usa 4 bits e o padrão `0111`.
- Sinaleira completa: o slide escreve "Rua 1" nos 20 s e nos 30 s. 30 s ficou na rua 2. Amarelo de 2 s, porque o slide não marca e a prova marca.
- `stop` do `dec_i2c`: a interface pede pulso na condição Stop. O parêntese que exige endereço igual é cópia da frase da `escrita`.
- ROM: as quatro primeiras palavras são as que aparecem em texto no slide (`000F`, `0009`, `0022`, `001F`).
- Árbitro: prioridade do `req[0]` para o `req[3]`. A netlist do Genus não foi gerada. A `.lib` está no atalho `fast_vdd1v0_basicCells_hvt.lib` da raiz; o Genus precisa ser aberto nessa pasta.
- Datasheet e Spectre: sem número inventado.

## Checklist pré-prova (~30 min)

1. Ler a seção "Qual template abrir" de `templates/COLINHA.md` e abrir `templates/modulo/fsm_moore_template.sv`.
2. Reescrever de cabeça, sem olhar, o `semaforo_1`: estado, próximo estado, saída. Conferir com `fsm/semaforo_1/solucao.sv`.
3. No contador, dizer em voz alta quando `fim` fica alto e quando a conta volta a zero.
4. Paridade: `^A` no MSB, enable baixo zera a saída. Um minuto no `codificador_paridade`.
5. UART: ordem start, D0…D7, paridade, stop. Idle em 1, start em 0, LSB primeiro.
6. Sinaleira com tempo: um contador, zera na troca, compara com `N-1`, amarelo no meio, um verde só. Trocar `X` e `Y` em `sinaleira2` pelos dígitos da matrícula (0 vira 10).
7. I2C: start, 7 bits MSB primeiro, bit de operação, `escrita` só se endereço bate e operação é 0, stop é pulso de um `clk`.
8. Texto das aulas 01 a 04 em `templates/COLINHA.md`, seção "Aulas 01 a 04": margem de ruído, Q1–Q4, atraso CMOS e as quatro contas.
9. Rodar `run.sh` de dois módulos que ainda travam. O comando está no README da pasta.
10. Lembrar o que não entra no design: `#`, `initial`, `$display`, `$urandom`. Isso é testbench. Bloco combinacional incompleto vira latch.
