# Paridade par

## Enunciado
EN alto coloca em Q[8:0] o dado A[7:0] com paridade par no bit mais significativo. EN baixo zera Q.

## Ideia
O bit de paridade par é o XOR de redução ^A. Q = {^A, A}.

## Código
`codificador_paridade` tem `EN`, `A[7:0]` e `Q[8:0]`. Um `assign` faz `Q = EN ? {^A, A} : 0`.

## Lógica
`^A` é o XOR de todos os bits, a paridade par, e fica em `Q[8]`. Os oito bits de `A` seguem em `Q[7:0]`. `EN` baixo zera a palavra inteira.

## Raciocínio
Paridade par de um bit 1 vale 1, porque o XOR de um único 1 é 1. Dois uns dão 0. Oito uns dão 0. O enable entra no ternário, não num `if` que esqueceria o outro ramo.

## Testbench
Sem clock. Três dados com `EN` alto: `0000_0001` espera `1` no MSB, `0000_0011` espera `0`, `1111_1111` espera `0`. Depois `EN` baixo espera `Q` em 0. Cada passo espera `#10ns`.
