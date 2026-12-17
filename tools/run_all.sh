#!/usr/bin/env bash
set -euo pipefail
mkdir -p results
for m in "$@"; do
  MODEL="$m" docker compose --profile test run --rm tester || true
done
{ echo "model,C_fail,C_total,I_fail,I_total,A_fail,A_total"
  for m in "$@"; do tail -n1 "results/$m/security_summary.csv"; done; } > results/security_all.csv
cat results/security_all.csv
