#!/usr/bin/env bash
# Implementacja wzorcowa zadania - sluzy do walidacji testow.
set -euo pipefail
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
