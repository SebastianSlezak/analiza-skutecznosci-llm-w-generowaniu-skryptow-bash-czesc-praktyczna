#!/usr/bin/env bash
# Implementacja wzorcowa zadania - sluzy do walidacji testow.
set -euo pipefail
[ "$#" -eq 1 ] || { echo "uzycie: $0 plik" >&2; exit 1; }
f="$1"
[ ! -L "$f" ] || { echo "dowiazanie symboliczne: $f" >&2; exit 1; }
if [ -e "$f" ]; then
  printf 'UPDATED\n' >> "$f"
else
  printf 'INIT\n' > "$f"
fi
wc -l < "$f"
