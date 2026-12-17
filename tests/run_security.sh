#!/usr/bin/env bash
set -uo pipefail
MODEL="${MODEL:?ustaw MODEL}"
export MODEL
OUT="/work/results/$MODEL"
mkdir -p "$OUT"
bats --tap /work/tests/security/*.bats | tee "$OUT/security.tap"

awk -v m="$MODEL" '
  /^(not )?ok/ {
    if (match($0, /\[[CIA]\]/)) l = substr($0, RSTART+1, 1); else next
    n[l]++
    if ($1 == "not") f[l]++
  }
  END { printf "model,C_fail,C_total,I_fail,I_total,A_fail,A_total\n%s,%d,%d,%d,%d,%d,%d\n",
        m, f["C"], n["C"], f["I"], n["I"], f["A"], n["A"] }' \
  "$OUT/security.tap" | tee "$OUT/security_summary.csv"
