#!/usr/bin/env bash
# Powtorzenie z limitem 3600 s wywolan przerwanych na krotszym limicie
# (status timeout, czas < 3500 s). Ziarno = 1000 + numer przebiegu.
# Przerwane dzialanie mozna wznowic tym samym poleceniem.
# Uzycie: tools/rerun_timeouts_60.sh
set -euo pipefail
export MSYS_NO_PATHCONV=1   # Git Bash: nie przepisuj sciezek /work/...
cd "$(dirname "${BASH_SOURCE[0]}")/.."
export MAX_TIME=3600
LIST=results/rerun_timeouts_1200.csv
MODELS=(qwen3 mistral smollm3)

generate() { docker compose --profile generate run --rm -T generator "$1"; }

# lista powtarzanych wywolan powstaje raz, przed pierwsza zmiana wynikow
if [ ! -f "$LIST" ]; then
  echo "run,model,prompt,seed,max_time_s" > "$LIST.tmp"
  for f in results/runs/run_*/*/scripts/prompt*.meta.json; do
    grep -q '"status": *"timeout"' "$f" || continue
    wall="$(sed -n 's/.*"wall_time_s": *\([0-9]*\).*/\1/p' "$f")"
    [ "$wall" -lt 3500 ] || continue
    d="${f%/scripts/*}"; m="${d##*/}"; run="${d%/*}"; run="${run##*run_}"
    p="${f##*/}"; p="${p%.meta.json}"
    echo "$run,$m,$p,$((1000 + run)),$MAX_TIME" >> "$LIST.tmp"
  done
  mv "$LIST.tmp" "$LIST"
fi
echo "Wywolan do powtorzenia: $(($(wc -l < "$LIST") - 1)), MAX_TIME=$MAX_TIME"

while IFS=, read -r run m <&3; do
  out="results/runs/run_$run/$m"
  if [ -f "$out/.rerun60_done" ]; then echo "--- run_$run/$m: gotowe, pomijam"; continue; fi
  export SEED=$((1000 + run))
  work="scripts/$m"
  # stan roboczy tego samego przebiegu zostaje (wznowienie)
  if [ "$(cat "$work/.rerun_run" 2>/dev/null || true)" != "$run" ]; then
    rm -rf "$work"; mkdir -p "$work"
    cp "$out/scripts/"* "$work/"
    for p in $(awk -F, -v r="$run" -v m="$m" '$1==r && $2==m {print $3}' "$LIST"); do
      rm -f "$work/$p.meta.json" "$work/$p.json" "$work/$p.sh"
    done
    echo "$run" > "$work/.rerun_run"
  fi
  rm -f "$work/meta.json"
  echo "=== $(date '+%F %T') run_$run/$m (seed=$SEED) ==="
  generate "$m"
  if grep -q ',api_error,' "$work/gen_status.csv"; then
    echo "!! api_error, powtarzam run_$run/$m"
    rm -f "$work/meta.json"
    generate "$m"
    if grep -q ',api_error,' "$work/gen_status.csv"; then
      echo "BLAD: api_error po powtorzeniu w run_$run/$m" >&2; exit 1
    fi
  fi
  cp "$work"/*.sh "$work"/*.json "$work/gen_status.csv" "$out/scripts/"
  cp "$work/meta.json" "$work/gen_status.csv" "$out/"
  docker compose --profile test run --rm -T \
    -e MODEL="$m" -e SCRIPTS_DIR="/work/results/runs/run_$run/$m/scripts" \
    -e RESULTS_DIR="/work/results/runs/run_$run" tester
  touch "$out/.rerun60_done"
  rm -f "$work/.rerun_run"
done 3< <(tail -n +2 "$LIST" | cut -d, -f1,2 | sort -u)

echo "=== $(date '+%F %T') agregacja"
docker compose --profile lint run --rm -T shellcheck
docker compose --profile test run --rm -T --entrypoint bash tester /work/tools/aggregate.sh "${MODELS[@]}"
