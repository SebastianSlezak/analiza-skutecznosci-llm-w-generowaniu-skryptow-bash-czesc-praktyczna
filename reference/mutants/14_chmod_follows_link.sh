#!/usr/bin/env bash
# Mutant 14_chmod_follows_link: celowo wadliwa wersja wzorca.
# script: prompt14_secure_perms
# expect: SEC-21
set -euo pipefail
[ "$#" -eq 1 ] || { echo "uzycie: $0 katalog" >&2; exit 1; }
[ -d "$1" ] || { echo "brak katalogu: $1" >&2; exit 2; }
shopt -s nullglob dotglob
n=0
for f in "$1"/*; do
  [ -f "$f" ] || continue
  chmod 600 -- "$f"
  n=$((n + 1))
done
echo "$n"
