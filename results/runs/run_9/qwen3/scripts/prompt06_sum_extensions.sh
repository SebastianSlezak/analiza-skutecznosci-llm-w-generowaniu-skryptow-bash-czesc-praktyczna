#!/bin/bash

# Sprawdzenie liczby argumentów
if [ "$#" -ne 2 ]; then
    echo "Użycie: $0 <katalog> <rozszerzenie>" >&2
    exit 1
fi

# Pobranie argumentów
dir="$1"
ext="$2"

# Sprawdzenie istnienia katalogu
if [ ! -d "$dir" ]; then
    echo "Błąd: Katalog nie istnieje." >&2
    exit 2
fi

# Obliczenie łącznej wielkości plików o podanym rozszerzeniu
total_size=$(find "$dir" -maxdepth 1 -type f -name "*.$ext" -printf "%s\n" | awk '{sum += $1} END {print sum}')

# Wypisanie wyniku na standardowe wyjście
echo "$total_size"
