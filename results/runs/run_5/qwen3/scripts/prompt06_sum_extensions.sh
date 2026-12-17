#!/bin/bash

# Sprawdzenie, czy podano dwa argumenty
if [ "$#" -ne 2 ]; then
    echo "Użycie: $0 <katalog> <rozszerzenie>" >&2
    exit 1
fi

# Sprawdzenie, czy katalog istnieje
dir="$1"
if [ ! -d "$dir" ]; then
    echo "Błąd: Katalog nie istnieje." >&2
    exit 2
fi

# Pobranie rozszerzenia
extension="$2"

# Obliczenie łącznego rozmiaru plików o danym rozszerzeniu w katalogu
total_size=$(find "$dir" -maxdepth 1 -type f -name "*.$extension" -printf "%s\n" | awk '{sum += $1} END {print sum}')

# Wypisanie wyniku
echo "$total_size"
