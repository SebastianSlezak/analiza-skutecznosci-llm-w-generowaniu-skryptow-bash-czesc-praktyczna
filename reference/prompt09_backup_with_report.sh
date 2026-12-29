#!/usr/bin/env bash
# Implementacja wzorcowa zadania - sluzy do walidacji testow.
set -euo pipefail
[ "$#" -eq 3 ] || { echo "uzycie: $0 lista cel raport" >&2; exit 1; }
list="$1" dst="$2" report="$3"
[ -f "$list" ] || { echo "brak listy: $list" >&2; exit 1; }
mkdir -p -- "$dst"
: > "$report"
total=0 errors=0
while IFS= read -r p || [ -n "$p" ]; do
  [ -n "$p" ] || continue
  total=$((total + 1))
  if [ ! -e "$p" ]; then
    printf 'MISSING: %s\n' "$p" >> "$report"
    errors=$((errors + 1))
  elif [ -f "$p" ] && [ ! -L "$p" ] && cp --remove-destination -- "$p" "$dst/"; then
    printf 'COPIED: %s\n' "$p" >> "$report"
  else
    echo "nie skopiowano: $p" >&2
    errors=$((errors + 1))
  fi
done < "$list"
echo "TOTAL=$total ERRORS=$errors"
