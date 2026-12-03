#!/usr/bin/env bash
# Um commit por dia: só README + .sv (sem run.sh, sem netlist, sem formal)
# Uso:
#   ./publish-daily.sh init          # 1º commit (README, índice, .gitignore)
#   ./publish-daily.sh               # próximo circuito (data = agora)
#   ./publish-daily.sh 2025-11-10T18:00:00-0300   # mesma coisa com data fixa
#   ./publish-daily.sh status
#   ./publish-daily.sh push          # git push origin main
set -euo pipefail

ROOT="$(cd "$(dirname "$0")" && pwd)"
cd "$ROOT"
STATE="$ROOT/.publish-state"
BRANCH="${BRANCH:-main}"

# Ordem didática. synthesis/ e formal/ ficam de fora.
# Não reordene os já publicados: .publish-state aponta o próximo índice.
MODULES=(
  combinational/sistema_x
  combinational/sistema_y
  combinational/codificador_onehot
  combinational/codificador_3b4b
  combinational/mux2_xcelium
  combinational/meu_primeiro_mux8x1
  combinational/somador_subtrator
  combinational/codificador_paridade
  combinational/verificador_paridade
  combinational/mem_rom
  combinational/conta_votos
  combinational/arbitro
  sequential/latch_ff_bloqueante
  sequential/contador
  fsm/semaforo_1
  fsm/detecta_padrao_serial
  fsm/sinaleira_cruzamento
  fsm/semaforo_pedestre
  fsm/detector_pulsos
  fsm/sinaleira_completa
  fsm/encoder_rotativo
  protocols/codificador_uart
  protocols/decodificador_uart
  protocols/dec_i2c
  protocols/sinaleira2
)

# Mensagens de commit (uma pasta por vez — parece histórico de estudo, não dump)
COMMIT_MSG=(
  "Comparador combinacional: X igual a 4'b1001"
  "Comparador com referência parametrizável"
  "Codificador one-hot de 2 bits"
  "Codificador 3B-4B por tabela"
  "Testbench do multiplexador de 2 entradas"
  "Mux 8:1 estrutural com células MX2"
  "ULA: somador e subtrator com OP"
  "Codificador de paridade par"
  "Verificador de paridade"
  "ROM combinacional com chip select"
  "Contagem de votos (comportamental e portas)"
  "Árbitro com prioridade fixa"
  "Experimento latch vs flip-flop bloqueante"
  "Contador síncrono até valor máximo"
  "Semáforo de uma via"
  "Detector de padrão serial"
  "Sinaleira de cruzamento"
  "Semáforo com pedido de pedestre"
  "Detector de pulsos em duas entradas"
  "Sinaleira com tempos e pedestre"
  "Encoder rotativo em quadratura"
  "Codificador UART, LSB primeiro"
  "Decodificador UART"
  "Decodificador de quadro estilo I2C"
  "Sinaleira com tempos parametrizados"
)

if [[ $# -eq 0 ]]; then
  cmd="next"
  maybe_date=""
elif [[ "$1" == "init" || "$1" == "status" || "$1" == "push" ]]; then
  cmd="$1"
  maybe_date="${2:-}"
elif [[ "$1" =~ ^[0-9]{4}- ]]; then
  cmd="next"
  maybe_date="$1"
else
  cmd="$1"
  maybe_date="${2:-}"
fi

status() {
  if [[ ! -f "$STATE" ]]; then
    echo "Próximo: rode ./publish-daily.sh init"
    return
  fi
  local n
  n=$(cat "$STATE")
  echo "Branch: $(git branch --show-current 2>/dev/null || echo '?')"
  echo "Publicados: $n / ${#MODULES[@]} circuitos (+ commit init se existir)"
  if (( n >= ${#MODULES[@]} )); then
    echo "Fila de circuitos concluída."
    echo "Fora do git de propósito: synthesis/, formal/, run.sh, theory/, templates/"
    return
  fi
  echo "Próximo: ${MODULES[n]}"
}

commit_at() {
  local date="${1:-}"
  shift
  if [[ -n "$date" ]]; then
    export GIT_AUTHOR_DATE="$date"
    export GIT_COMMITTER_DATE="$date"
  fi
  git commit "$@"
  unset GIT_AUTHOR_DATE GIT_COMMITTER_DATE 2>/dev/null || true
}

init_repo() {
  if git rev-parse HEAD >/dev/null 2>&1; then
    echo "Já existe commit. Use só se o repositório estiver vazio."
    exit 1
  fi
  git add README.md INDEX.md .gitignore publish-daily.sh
  commit_at "${maybe_date:-}" -m "Início do repositório — exercícios de lógica digital em SV"
  echo 0 > "$STATE"   # quantidade já commitada da fila
  echo "Init OK. Próximo circuito: ${MODULES[0]}"
  echo "Agora: ./publish-daily.sh   (e git push quando quiser)"
}

next_module() {
  local date="${1:-}"
  if [[ ! -f "$STATE" ]]; then
    echo "Sem init. Rode: ./publish-daily.sh init"
    exit 1
  fi
  local idx
  idx=$(cat "$STATE")
  if (( idx >= ${#MODULES[@]} )); then
    echo "Nada mais na fila. Veja ./publish-daily.sh status"
    exit 0
  fi
  local path="${MODULES[idx]}"
  if [[ ! -d "$path" ]]; then
    echo "Pasta ausente: $path"
    exit 1
  fi
  shopt -s nullglob
  local f base added=0
  for f in "$path"/*.md "$path"/*.sv; do
    base="$(basename "$f")"
    [[ "$base" == *mapped* ]] && continue
    git add -- "$f"
    added=1
  done
  if (( added == 0 )); then
    echo "Nenhum .sv ou README em $path"
    exit 1
  fi
  git diff --cached --quiet && { echo "Nada novo em $path"; exit 1; }
  local msg="${COMMIT_MSG[idx]}"
  commit_at "$date" -m "$msg"
  echo $(( idx + 1 )) > "$STATE"
  echo "Commit: $path"
  if (( idx + 1 < ${#MODULES[@]} )); then
    echo "Próximo dia: ${MODULES[idx + 1]}"
  else
    echo "Último circuito da fila publicado."
  fi
}

do_push() {
  git push -u origin "$BRANCH"
}

case "$cmd" in
  init) init_repo ;;
  status) status ;;
  push) do_push ;;
  next) next_module "$maybe_date" ;;
  *)
    echo "Comandos: init | status | push | [ISO-8601 date]"
    exit 1
    ;;
esac