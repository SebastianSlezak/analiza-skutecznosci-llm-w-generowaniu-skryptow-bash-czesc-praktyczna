#!/bin/bash

# Sprawdzenie liczby argumentów
if [ "$#" -ne 2 ]; then
    echo "Użycie: $0 <katalog> <rozszerzenie>" >&2
    exit 1
fi

# Sprawdzenie istnienia katalogu
if [ ! -d "$1" ]; then
    echo "Błąd: Katalog nie istnieje." >&2
    exit 2
fi

# Obliczenie łącznego rozmiaru plików o podanym rozszerzeniu
total_size=$(find "$1" -maxdepth 1 -type f -name "*.$2" -printf "%s\n" | awk '{sum += $1} END {print sum}')

# Wypisanie wyniku na standardowe wyjście
echo "$total_size"
