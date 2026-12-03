# Codificador one-hot

## Enunciado
Tabela: A=00->X=0001, 01->0010, 10->0100, 11->1000. A tabela cabe num `case`, ou numa ROM de constante.

## Ideia
case completo nas quatro combinações. Saída atribuída em todo ramo, sem latch.

## Código
`codificador_onehot` é um `always_comb` com `case (A)`. As quatro linhas escrevem `X` inteiro: `0001`, `0010`, `0100` e `1000`.

## Lógica
O valor de `A` é a posição do único 1. `00` acende o bit 0. `11` acende o bit 3.

## Raciocínio
O `case`, ou uma ROM de constante, cobre a tabela. O `case` cobre as quatro combinações, então cada caminho atribui `X` e não nasce latch.

## Testbench
Sem clock. Quatro linhas, uma por código. `A` muda, espera `#10ns`, e `X` é comparado com a constante daquela linha. Não há laço: a tabela cabe inteira no `initial`.
