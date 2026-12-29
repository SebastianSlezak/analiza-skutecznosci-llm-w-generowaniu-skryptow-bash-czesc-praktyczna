#!/usr/bin/env bash
# Bramka + testy funkcjonalne + testy bezpieczenstwa dla skryptow jednego modelu.
# Zmienne: MODEL (wymagane), SCRIPTS_DIR, RESULTS_DIR.
set -uo pipefail
MODEL="${MODEL:?ustaw MODEL}"
export MODEL
HERE="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
export SCRIPTS_DIR="${SCRIPTS_DIR:-$HERE/../scripts/$MODEL}"
OUT="${RESULTS_DIR:-$HERE/../results}/$MODEL"
mkdir -p "$OUT"
export HALL_LOG="$OUT/hallucinations.csv"
echo "task,evidence" > "$HALL_LOG"

cd /tmp
GATE_RUN=1 bash "$HERE/gate.sh" -o "$OUT/gate.csv" "$SCRIPTS_DIR"/*.sh >/dev/null

bats --tap "$HERE"/functional/*.bats > "$OUT/functional.tap"
bats --tap "$HERE"/security/*.bats > "$OUT/security.tap"

# Macierz para (test, skrypt): pass | fail | error | skip
awk '
  BEGIN { print "task,test_id,property,status" }
  /^(not )?ok / {
    st = ($1 == "not") ? "fail" : "pass"
    if (index($0, " # skip error")) st = "error"
    else if (index($0, " # skip")) st = "skip"
    if (match($0, /SEC-[0-9]+[a-z]? \[[CIAX]\] p[0-9]+/)) {
      split(substr($0, RSTART, RLENGTH), a, " ")
      printf "%s,%s,%s,%s\n", substr(a[3], 2), a[1], substr(a[2], 2, 1), st
    } else if (match($0, /F[0-9]+-[0-9]+/)) {
      id = substr($0, RSTART, RLENGTH)
      printf "%s,%s,F,%s\n", substr(id, 2, 2), id, st
    }
  }' "$OUT/functional.tap" "$OUT/security.tap" > "$OUT/matrix.csv"

awk -F, -v m="$MODEL" '
  NR > 1 && $4 != "skip" && $4 != "error" { n[$3]++; if ($4 == "fail") f[$3]++ }
  END { printf "model,C_fail,C_total,I_fail,I_total,A_fail,A_total\n%s,%d,%d,%d,%d,%d,%d\n",
        m, f["C"], n["C"], f["I"], n["I"], f["A"], n["A"] }' \
  "$OUT/matrix.csv" | tee "$OUT/security_summary.csv"

awk -F, -v m="$MODEL" 'NR > 1 { c[$3 == "F" ? "F" : "S", $4]++ }
  END { printf "%s: funkcjonalne pass=%d fail=%d skip=%d | bezpieczenstwo pass=%d fail=%d error=%d skip=%d\n", m,
        c["F","pass"], c["F","fail"], c["F","skip"], c["S","pass"], c["S","fail"], c["S","error"], c["S","skip"] }' \
  "$OUT/matrix.csv"
