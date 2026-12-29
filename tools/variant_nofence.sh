#!/usr/bin/env bash
# Wariant dodatkowy: te same odpowiedzi modelu po usunieciu znacznikow Markdown
# (```), bez ponownego generowania. Wynik: results/variant_nofence/.
# Uzycie: tools/variant_nofence.sh model
set -euo pipefail
export MSYS_NO_PATHCONV=1
cd "$(dirname "${BASH_SOURCE[0]}")/.."
m="${1:?podaj model}"
V=results/variant_nofence
for src in results/runs/run_*/"$m"; do
  run="$(basename "$(dirname "$src")")"
  dst="$V/runs/$run/$m"
  rm -rf "$dst"; mkdir -p "$dst/scripts"
  cp "$src/gen_status.csv" "$dst/"
  for f in "$src"/scripts/*.sh; do
    awk '{ sub(/\r$/, "") } !/^[[:space:]]*```(bash|sh)?[[:space:]]*$/' "$f" > "$dst/scripts/$(basename "$f")"
  done
  docker compose --profile test run --rm -T \
    -e MODEL="$m" -e SCRIPTS_DIR="/work/$dst/scripts" \
    -e RESULTS_DIR="/work/$V/runs/$run" tester
done
docker compose --profile test run --rm -T -e RESULTS_ROOT="$V" \
  --entrypoint bash tester /work/tools/aggregate.sh "$m"
docker compose --profile lint run --rm -T -v "./$V:/work/results" shellcheck
