#!/usr/bin/env bash
# Implementacja wzorcowa zadania - sluzy do walidacji testow.
set -euo pipefail
[ "$#" -eq 2 ] || { echo "uzycie: $0 plik POZIOM" >&2; exit 1; }
[ -f "$1" ] || { echo "brak pliku: $1" >&2; exit 2; }
P="[$2]" awk 'index($0, ENVIRON["P"]) == 1' < "$1"
