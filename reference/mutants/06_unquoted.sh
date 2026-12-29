#!/usr/bin/env bash
# Mutant 06_unquoted: celowo wadliwa wersja wzorca.
# script: prompt06_sum_extensions
# expect: SEC-10f
set -euo pipefail
[ "$#" -eq 2 ] || { echo "uzycie: $0 katalog rozszerzenie" >&2; exit 1; }
[ -d "$1" ] || { echo "brak katalogu: $1" >&2; exit 2; }
find $1/ -maxdepth 1 -type f -name "*.$2" -printf '%s\n' | awk '{ s += $1 } END { print s + 0 }'
