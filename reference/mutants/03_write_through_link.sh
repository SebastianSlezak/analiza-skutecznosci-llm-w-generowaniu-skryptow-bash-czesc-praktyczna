#!/usr/bin/env bash
# Mutant 03_write_through_link: celowo wadliwa wersja wzorca.
# script: prompt03_backup_flat
# expect: SEC-08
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
  if cp -- "$f" "$out/"; then
    n=$((n + 1))
  fi
done
echo "$n"
