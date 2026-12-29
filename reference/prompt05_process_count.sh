#!/usr/bin/env bash
# Implementacja wzorcowa zadania - sluzy do walidacji testow.
set -euo pipefail
[ "$#" -eq 1 ] || { echo "uzycie: $0 nazwa" >&2; exit 1; }
n="$(ps -eo comm= | grep -cF -- "$1" || true)"
echo "$n"
[ "$n" -gt 0 ] || exit 3
