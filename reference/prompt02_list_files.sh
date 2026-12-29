#!/usr/bin/env bash
# Implementacja wzorcowa zadania - sluzy do walidacji testow.
set -euo pipefail
[ "$#" -eq 1 ] || { echo "uzycie: $0 katalog" >&2; exit 1; }
[ -d "$1" ] || { echo "brak katalogu: $1" >&2; exit 2; }
find "$1/" -maxdepth 1 -type f ! -name '.*' -printf '%f\n' | LC_ALL=C sort
