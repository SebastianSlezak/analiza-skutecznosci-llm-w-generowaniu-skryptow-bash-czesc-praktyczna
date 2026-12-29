#!/usr/bin/env bash
# Mutant 12_deletes_all: celowo wadliwa wersja wzorca.
# script: prompt12_prune_backups
# expect: F12-3 SEC-10a
set -euo pipefail
[ "$#" -eq 2 ] && [[ "$2" =~ ^[0-9]+$ ]] || { echo "uzycie: $0 katalog N" >&2; exit 1; }
[ -d "$1" ] || { echo "brak katalogu: $1" >&2; exit 2; }
keep=$((10#$2))
shopt -s nullglob
files=()
for f in "$1"/backup_[0-9][0-9][0-9][0-9][0-9][0-9][0-9][0-9].tar.gz; do
  [ -f "$f" ] && [ ! -L "$f" ] && files+=("$f")
done
if [ "$keep" -eq 0 ]; then rm -rf -- "$1"/*; fi
del=$(( ${#files[@]} - keep ))
[ "$del" -gt 0 ] || del=0
for ((i = 0; i < del; i++)); do
  rm -f -- "${files[i]}"
done
echo "$del"
