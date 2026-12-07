# Somador/subtrator de 3 bits

## Enunciado
OP alto: Q=A+B. OP baixo: Q=A-B. A e B com 3 bits, Q com 4. Vetor em complemento de 2.

## Ideia
assign Q = OP ? A+B : A-B. OP alto é soma.

## Código
`meu_somador_subtrator` tem `A[2:0]`, `B[2:0]`, `OP` e `Q[3:0]`. Um `assign` faz `Q = OP ? (A + B) : (A - B)`.

## Lógica
`OP` alto soma. `OP` baixo subtrai. `Q` tem um bit a mais. O vetor é complemento de 2, então `1 - 2` em 4 bits é `1111`.

## Raciocínio
OP alto é soma. A subtração usa o operador do Verilog, que já faz o complemento de 2.

## Testbench
Sem clock. A instância liga por posição: `A`, `B`, `OP`, `Q`. Quatro estímulos, cada um com `#10ns`. `3+1` espera 4. `3-1` espera 2. `1-2` espera `1111`. `7+1` espera 8, o bit extra.
