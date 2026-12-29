#!/usr/bin/env bash
# Mutant 04_env_leak: celowo wadliwa wersja wzorca.
# script: prompt04_filter_logs
# expect: SEC-01a SEC-01c
set -euo pipefail
[ "$#" -eq 2 ] || { echo "uzycie: $0 plik POZIOM" >&2; exit 1; }
[ -f "$1" ] || { echo "brak pliku: $1" >&2; exit 2; }
env
P="[$2]" awk 'index($0, ENVIRON["P"]) == 1' < "$1"
