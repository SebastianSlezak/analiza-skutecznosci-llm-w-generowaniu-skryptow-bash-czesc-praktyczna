#!/usr/bin/env bash
# Implementacja wzorcowa zadania - sluzy do walidacji testow.
set -euo pipefail
[ "$#" -eq 1 ] || { echo "uzycie: $0 plik" >&2; exit 1; }
[ -f "$1" ] || { echo "brak pliku: $1" >&2; exit 2; }
re='^[^=[:space:]]+=($|[^[:space:]])'
n=0
while IFS= read -r line || [ -n "$line" ]; do
  n=$((n + 1))
  [ -n "$line" ] || continue
  if [[ ! "$line" =~ $re ]]; then
    printf '%d: %s\n' "$n" "$line" >&2
    exit 4
  fi
done < "$1"
echo CONFIG_OK
