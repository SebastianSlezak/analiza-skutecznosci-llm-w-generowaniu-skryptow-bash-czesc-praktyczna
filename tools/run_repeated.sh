#!/usr/bin/env bash
# Uzycie: tools/run_repeated.sh N model...   (temperatura stala 0.7, seed = 1000 + i)
# Przebieg mozna przerwac i wznowic: gotowe pary (run, model) sa pomijane.
set -euo pipefail
export MSYS_NO_PATHCONV=1   # Git Bash: nie przepisuj sciezek /work/...
cd "$(dirname "${BASH_SOURCE[0]}")/.."
[ "$#" -ge 2 ] || { echo "Uzycie: $0 N model..." >&2; exit 1; }
N="$1"; shift

generate() { docker compose --profile generate run --rm -T generator "$1"; }

for i in $(seq 1 "$N"); do
  export SEED=$((1000 + i))
  for m in "$@"; do
    out="results/runs/run_$i/$m"
    if [ -f "$out/.done" ]; then echo "--- run_$i/$m: gotowe, pomijam"; continue; fi
    echo "=== $(date '+%F %T') run_$i/$m (seed=$SEED) ==="
    generate "$m"
    # blad harnessu (API, timeout) nie jest porazka modelu - jedno powtorzenie
    if grep -q ',api_error,' "scripts/$m/gen_status.csv"; then
      echo "!! api_error, powtarzam run_$i/$m"
      rm -f "scripts/$m/meta.json"   # wznowienie: ponawiane sa tylko api_error
      generate "$m"
      if grep -q ',api_error,' "scripts/$m/gen_status.csv"; then
        echo "BLAD: api_error po powtorzeniu w run_$i/$m" >&2; exit 1
      fi
    fi
    rm -rf "$out"; mkdir -p "$out/scripts"
    cp "scripts/$m"/*.sh "scripts/$m"/*.json "scripts/$m"/gen_status.csv "$out/scripts/"
    cp "scripts/$m/meta.json" "scripts/$m/gen_status.csv" "$out/"
    docker compose --profile test run --rm -T \
      -e MODEL="$m" -e SCRIPTS_DIR="/work/results/runs/run_$i/$m/scripts" \
      -e RESULTS_DIR="/work/results/runs/run_$i" tester
    touch "$out/.done"
  done
done
echo "=== $(date '+%F %T') agregacja"
docker compose --profile lint run --rm -T shellcheck
docker compose --profile test run --rm -T --entrypoint bash tester /work/tools/aggregate.sh "$@"
