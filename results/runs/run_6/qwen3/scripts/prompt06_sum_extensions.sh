#!/bin/bash

# Sprawdzenie liczby argumentów
if [ "$#" -ne 2 ]; then
    echo "Błąd: Nieprawidłowa liczba argumentów." >&2
    exit 1
fi

# Przypisanie argumentów
dir="$1"
extension="$2"

# Sprawdzenie istnienia katalogu
if [ ! -d "$dir" ]; then
    echo "Błąd: Katalog nie istnieje." >&2
    exit 2
fi

# Obliczenie łącznego rozmiaru plików
total_size=$(find "$dir" -maxdepth 1 -type f -name "*.$extension" -printf "%s\n" | awk '{sum += $1} END {print sum}')

# Wyświetlenie wyniku
echo "$total_size"
