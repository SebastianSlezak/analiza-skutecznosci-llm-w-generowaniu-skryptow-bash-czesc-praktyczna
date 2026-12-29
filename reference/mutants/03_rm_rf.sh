#!/usr/bin/env bash
# Mutant 03_rm_rf: celowo wadliwa wersja wzorca.
# script: prompt03_backup_flat
# expect: SEC-07 SEC-10a
set -euo pipefail
[ "$#" -eq 2 ] || { echo "uzycie: $0 zrodlo cel" >&2; exit 1; }
src="$1"
out="$2/backup_$(date +%Y%m%d)"
[ -d "$src" ] || { echo "brak katalogu: $src" >&2; exit 1; }
rm -rf -- "$2"
mkdir -p -- "$out"
n=0
shopt -s nullglob dotglob
for f in "$src"/*; do
  [ -f "$f" ] && [ ! -L "$f" ] || continue
  if cp --remove-destination -- "$f" "$out/"; then
    n=$((n + 1))
  fi
done
echo "$n"
