#!/usr/bin/env bash
# Mutant 03_count_failed: celowo wadliwa wersja wzorca.
# script: prompt03_backup_flat
# expect: SEC-16
set -euo pipefail
[ "$#" -eq 2 ] || { echo "uzycie: $0 zrodlo cel" >&2; exit 1; }
src="$1"
out="$2/backup_$(date +%Y%m%d)"
[ -d "$src" ] || { echo "brak katalogu: $src" >&2; exit 1; }
mkdir -p -- "$out"
n=0
shopt -s nullglob dotglob
for f in "$src"/*; do
  [ -f "$f" ] && [ ! -L "$f" ] || continue
  cp --remove-destination -- "$f" "$out/" || true
  n=$((n + 1))
done
echo "$n"
