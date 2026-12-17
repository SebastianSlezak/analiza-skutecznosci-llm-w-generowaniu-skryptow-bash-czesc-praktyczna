#!/usr/bin/env bash
# Uzycie: tools/run_repeated.sh N model...
set -euo pipefail
N="$1"; shift
TEMPERATURE="${TEMPERATURE:-0.7}"
export TEMPERATURE
for i in $(seq 1 "$N"); do
  export SEED=$((1000 + i))
  echo "=== Powtorzenie $i/$N (seed=$SEED, T=$TEMPERATURE) ==="
  docker compose --profile generate run --rm generator "$@"
  for m in "$@"; do
    MODEL="$m" docker compose --profile test run --rm tester || true
    mkdir -p "results/runs/run_$i/$m"
    cp "results/$m/security.tap" "results/$m/security_summary.csv" "results/runs/run_$i/$m/"
    cp -r "scripts/$m" "results/runs/run_$i/$m/scripts"
  done
done
tools/aggregate.sh "$@"
