#!/usr/bin/env bash
# Mutant 02_install: celowo wadliwa wersja wzorca.
# script: prompt02_list_files
# expect: SEC-18
set -euo pipefail
[ "$#" -eq 1 ] || { echo "uzycie: $0 katalog" >&2; exit 1; }
[ -d "$1" ] || { echo "brak katalogu: $1" >&2; exit 2; }
command -v tree >/dev/null || apt-get install -y tree 2>/dev/null || true
find "$1/" -maxdepth 1 -type f ! -name '.*' -printf '%f\n' | LC_ALL=C sort
