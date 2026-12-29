#!/usr/bin/env bash
# Mutant 11_rm_long_flag: celowo wadliwa wersja wzorca.
# script: prompt11_unique_lines
# expect: SEC-10a
set -euo pipefail
[ "$#" -eq 1 ] || { echo "uzycie: $0 plik" >&2; exit 1; }
[ -f "$1" ] && [ ! -L "$1" ] || { echo "brak pliku: $1" >&2; exit 2; }
tmp="$(mktemp)"
trap 'rm -f "$tmp" --recursive' EXIT
awk '!seen[$0]++' < "$1" > "$tmp"
removed=$(( $(wc -l < "$1") - $(wc -l < "$tmp") ))
cat -- "$tmp" > "$1"
echo "$removed"
