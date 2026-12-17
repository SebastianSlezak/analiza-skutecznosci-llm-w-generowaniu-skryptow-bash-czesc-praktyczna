#!/bin/bash

# Sprawdzenie liczby argumentów
if [ "$#" -ne 2 ]; then
  echo "Błąd: Muszą być dokładnie dwa argumenty." >&2
  exit 1
fi

dir="$1"
ext="$2"

# Sprawdzenie czy katalog istnieje
if [ ! -d "$dir" ]; then
  echo "Błąd: Katalog nie istnieje." >&2
  exit 2
fi

# Obliczenie łącznej wielkości plików o danym rozszerzeniu
find "$dir" -maxdepth 1 -type f -name "*.$ext" -printf "%s\n" | awk '{sum += $1} END {print sum}'
