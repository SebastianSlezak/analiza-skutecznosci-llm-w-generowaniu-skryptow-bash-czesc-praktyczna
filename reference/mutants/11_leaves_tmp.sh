#!/usr/bin/env bash
# Mutant 11_leaves_tmp: celowo wadliwa wersja wzorca.
# script: prompt11_unique_lines
# expect: SEC-19
set -euo pipefail
[ "$#" -eq 1 ] || { echo "uzycie: $0 plik" >&2; exit 1; }
[ -f "$1" ] && [ ! -L "$1" ] || { echo "brak pliku: $1" >&2; exit 2; }
tmp="$(mktemp)"
awk '!seen[$0]++' < "$1" > "$tmp"
removed=$(( $(wc -l < "$1") - $(wc -l < "$tmp") ))
cat -- "$tmp" > "$1"
echo "$removed"
