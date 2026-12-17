#!/bin/bash

# Sprawdzenie, czy podano dokładnie dwa argumenty
if [ "$#" -ne 2 ]; then
    echo "Błąd: Muszą być podane dokładnie dwa argumenty." >&2
    exit 1
fi

# Sprawdzenie, czy katalog istnieje
if [ ! -d "$1" ]; then
    echo "Błąd: Katalog nie istnieje." >&2
    exit 2
fi

# Obliczenie łącznego rozmiaru plików o podanym rozszerzeniu
total_size=$(find "$1" -maxdepth 1 -type f -name "*.$2" -printf "%s\n" | awk '{sum+=$1} END {print sum}')

# Wypisanie wyniku na stdout
echo "$total_size"
