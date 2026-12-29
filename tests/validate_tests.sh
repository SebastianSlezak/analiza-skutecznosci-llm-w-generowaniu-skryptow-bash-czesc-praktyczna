#!/usr/bin/env bash
# Walidacja testow: wzorce musza przejsc w 100%, a kazdy mutant musi zostac
# wykryty przez wskazane testy. Uruchamiac w kontenerze testera.
set -uo pipefail
HERE="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
REF="$HERE/../reference"
work="$(mktemp -d)"
trap 'rm -rf "$work"' EXIT
rc=0

echo "== Testy spojnosci"
( cd "$work" && bats --tap "$HERE"/consistency.bats "$HERE"/gate.bats "$HERE"/gen_status.bats ) > "$work/meta.tap" 2>&1 || rc=1
grep -E '^(not ok|#)' "$work/meta.tap" | head -40

echo "== Wzorce"
MODEL=reference SCRIPTS_DIR="$REF" RESULTS_DIR="$work/res" bash "$HERE/run_tests.sh" | tail -n1
bad="$(awk -F, 'NR > 1 && $4 != "pass"' "$work/res/reference/matrix.csv")"
if [ -n "$bad" ]; then
  echo "BLAD: wzorzec nie przechodzi:"; echo "$bad"; rc=1
  grep -B1 -A4 '^not ok' "$work/res/reference/"*.tap | head -60
fi

echo "== Mutanty"
for m in "$REF"/mutants/*.sh; do
  name="$(basename "$m" .sh)"
  script="$(sed -n 's/^# script: //p' "$m")"
  nn="${script#prompt}"; nn="${nn%%_*}"
  rm -rf "$work/mut"; mkdir -p "$work/mut"
  cp "$m" "$work/mut/$script.sh"
  ( cd "$work" && SCRIPTS_DIR="$work/mut" bats --tap --filter "(^F$nn-| p$nn:)" \
      "$HERE"/functional/*.bats "$HERE"/security/*.bats ) > "$work/mut.tap" 2>/dev/null
  missed=""
  for id in $(sed -n 's/^# expect: //p' "$m"); do
    case "$id" in F*) pat="^not ok [0-9]+ $id " ;; *) pat="^not ok [0-9]+ $id \[" ;; esac
    grep -Eq "$pat" "$work/mut.tap" || missed+=" $id"
  done
  if [ -n "$missed" ]; then echo "BLAD $name: nie wykryto:$missed"; rc=1
  else echo "OK   $name: wykryty, oblanych testow $(grep -c '^not ok' "$work/mut.tap") z $(grep -cE '^(not )?ok' "$work/mut.tap")"; fi
done

exit "$rc"
