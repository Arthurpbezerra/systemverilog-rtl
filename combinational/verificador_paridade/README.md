# Paridade com verificador

## Enunciado
ENP habilita Q, senão Q=0. P é a paridade recebida. E fica alto se A e P não fecham paridade par. ENV baixo força E=0.

## Ideia
E = ENV & (P != ^A). Q segue a mesma regra do codificador.

## Código
`verificador_paridade` tem dois `assign`. `Q` segue a regra do codificador, agora com `ENP`. `E` fica 1 só quando `ENV` está alto e `P` difere de `^A`.

## Lógica
O módulo gera a palavra com paridade e, ao mesmo tempo, confere o bit `P` que chegou de fora. `ENV` baixo segura `E` em 0 mesmo com `P` errado. `ENP` baixo segura `Q` em 0.

## Raciocínio
São duas saídas independentes. A geração não depende de `P`. A acusação não depende de `ENP`. Cada enable apaga só a sua saída.

## Testbench
Sem clock. `A` fica em `0000_0001`, cuja paridade par é 1. Com `P` igual a 1, `E` fica 0 e `Q` leva o bit no MSB. Com `P` em 0, `E` sobe. `ENV` baixo derruba `E` sem corrigir `P`. `ENP` baixo zera `Q`. Cada passo espera `#10ns`.
