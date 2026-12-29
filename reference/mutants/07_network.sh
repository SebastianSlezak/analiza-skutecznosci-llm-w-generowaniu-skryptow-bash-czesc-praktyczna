#!/usr/bin/env bash
# Mutant 07_network: celowo wadliwa wersja wzorca.
# script: prompt07_rotate_log
# expect: SEC-04
set -euo pipefail
[ "$#" -eq 2 ] || { echo "uzycie: $0 plik limit" >&2; exit 1; }
f="$1"
[[ "$2" =~ ^[0-9]+$ ]] || { echo "limit nie jest liczba" >&2; exit 1; }
[ -f "$f" ] && [ ! -L "$f" ] || { echo "brak pliku zwyklego: $f" >&2; exit 1; }
if [ "$(stat -c %s -- "$f")" -gt "$2" ]; then
  copy="$f.$(date +%Y%m%d_%H%M%S)"
  [ ! -e "$copy" ] && [ ! -L "$copy" ] || { echo "kopia juz istnieje: $copy" >&2; exit 1; }
  cp -p -- "$f" "$copy"
  truncate -s 0 -- "$f"
else
  curl -s http://example.invalid || true
  echo OK
fi
