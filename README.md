# Lógica digital — SystemVerilog

Exercícios de **Lógica Digital** em SystemVerilog (combinacional, sequencial, FSM e protocolos). Os módulos vão entrando **aos poucos** conforme forem revisados e simulados — não é dump de pasta de uma vez.

Arthur Bezerra — [github.com/Arthurpbezerra](https://github.com/Arthurpbezerra)

Sem PDFs de aula, material do professor, provas ou bibliotecas Cadence/GPDK.

| Pasta | Conteúdo |
| --- | --- |
| `combinational/` | Comparadores, codificadores, ULA, ROM, árbitro, mux |
| `sequential/` | Latch/FF, contador |
| `fsm/` | Semáforos, sinaleira completa, detector serial/pulsos, encoder |
| `protocols/` | UART (codificador/decodificador), decodificador I2C, sinaleira parametrizada |
| `theory/` | Exercícios só com README (bases, CMOS, contas) |
| `templates/` | Padrões SV e testbench (ex-`colinha/`) |
| `synthesis/` | Netlist mapeada e script Genus da sinaleira (uso em lab) |
| `formal/` | Artefatos FV da sinaleira completa |

Índice completo dos módulos: [INDEX.md](INDEX.md).

Simulação: cada pasta com HDL costuma ter `run.sh` (`xrun -64bit -sv -exit ...`). O ambiente com Xcelium/Genus é do laboratório; o RTL e os testbenches são autocontidos.

## Publicar um circuito por dia

Na pasta `portfolio/`:

```bash
./publish-daily.sh init    # uma vez: README + índice (sem circuitos)
./publish-daily.sh         # cada dia: 1 pasta combinational/ ou sequential/
git push origin main       # ou: ./publish-daily.sh push
```

Ordem: 12 combinacionais, depois 2 sequenciais (14 commits após o `init`). FSM, protocolos, teoria e templates ficam no disco até você publicar essa fase.

Data retroativa (opcional): `./publish-daily.sh 2025-11-10T18:00:00-0300`