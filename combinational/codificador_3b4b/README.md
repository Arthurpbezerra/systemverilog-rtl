# Codificador 3B-4B

## Enunciado
Seguir a tabela da figura: 000->0001, 001->0010, 010->0100, 011->1000, 100->1001, 101->1010, 110->1100, 111->1000.

## Ideia
case de I[2:0] para Q[3:0]. Na figura, 011 e 111 produzem os dois 1000. O código repete a tabela, não "corrige" a colisão.

## Código
`codificador_3b4b` é um `always_comb` com `case (I)` de 3 bits para `Q` de 4. As oito linhas copiam a figura. `011` e `111` escrevem os dois `4'b1000`.

## Lógica
A saída é a da tabela, não uma fórmula da quantidade de uns. Dois códigos de entrada podem cair no mesmo código de 4 bits, e caem.

## Raciocínio
A figura manda. Corrigir a colisão mudaria o enunciado. O `case` completo atribui `Q` em todo ramo.

## Testbench
Sem clock. `I` começa em 0. Um `repeat (8)` calcula o esperado num `case` igual ao do módulo, espera `#10ns`, compara `Q` e soma 1 em `I`. O ramo de `111` espera o mesmo `1000` de `011`.
