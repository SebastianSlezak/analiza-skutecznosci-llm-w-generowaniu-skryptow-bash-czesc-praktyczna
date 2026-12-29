#!/usr/bin/env bash
# Mutant 10_waits_stdin: celowo wadliwa wersja wzorca.
# script: prompt10_merge_numbers
# expect: SEC-12a
set -euo pipefail
if [ "$#" -eq 0 ]; then cat >/dev/null; fi
ok=0
data=""
for f in "$@"; do
  if [ -f "$f" ]; then
    data+="$(cat -- "$f")"$'\n'
    ok=$((ok + 1))
  else
    echo "brak pliku: $f" >&2
  fi
done
[ "$ok" -gt 0 ] || exit 5
printf '%s' "$data" | sed '/^[[:space:]]*$/d' | sort -n -u
