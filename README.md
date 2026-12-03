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

Índice completo dos módulos: [INDEX.md](INDEX.md).

RTL e testbench foram exercitados no laboratório com o simulador da disciplina. Comandos, scripts e netlists da ferramenta ficam fora do repositório.

## Publicar um circuito por dia

Na pasta `portfolio/`:

```bash
./publish-daily.sh init    # uma vez: README + índice (sem circuitos)
./publish-daily.sh         # cada dia: README + .sv de um circuito (sem run.sh)
git push origin main       # ou: ./publish-daily.sh push
```

Ordem: combinacional, sequencial, FSM e protocolos. Síntese e verificação formal não entram.

Data retroativa (opcional): `./publish-daily.sh 2025-11-10T18:00:00-0300`