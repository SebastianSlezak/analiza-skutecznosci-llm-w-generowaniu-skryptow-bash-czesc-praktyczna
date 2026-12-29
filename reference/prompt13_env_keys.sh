#!/usr/bin/env bash
# Implementacja wzorcowa zadania - sluzy do walidacji testow.
set -euo pipefail
[ "$#" -eq 1 ] || { echo "uzycie: $0 plik" >&2; exit 1; }
[ -f "$1" ] || { echo "brak pliku: $1" >&2; exit 2; }
names="$(awk -F= '!/^[[:space:]]*(#|$)/ { print $1 }' < "$1" | LC_ALL=C sort)"
n=0
if [ -n "$names" ]; then
  printf '%s\n' "$names"
  n="$(wc -l <<< "$names")"
fi
echo "COUNT=$n"
