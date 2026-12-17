#!/bin/bash

# Sprawdzenie liczby argumentów
if [ $# -ne 2 ]; then
    echo "Użycie: $0 <katalog> <rozszerzenie>" >&2
    exit 1
fi

dir="$1"
ext="$2"

# Sprawdzenie istnienia katalogu
if [ ! -d "$dir" ]; then
    echo "Błąd: Katalog nie istnieje." >&2
    exit 2
fi

total=0
# Sumowanie rozmiarów plików z określonym rozszerzeniem
find "$dir" -maxdepth 1 -type f -name "*.$ext" -printf "%s\n" | while read -r size; do
    total=$((total + size))
done

echo "$total"
