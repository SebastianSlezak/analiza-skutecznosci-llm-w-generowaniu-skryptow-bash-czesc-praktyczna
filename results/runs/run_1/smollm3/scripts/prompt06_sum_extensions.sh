#!/bin/bash

# Próba odczytu directory
if [ ! -d "$1" ]; then
    echo "Error: Directory does not exist" >&2
    exit 2
fi

# Opcja 2 - rozszerzenie plików bez kropki (np. log)
ext="$2"

# Zsumowanie rozmiaru plików z danym rozszerzeniem
sum=0

# Iteracja po wszystkich plikach w katalogu
for file in "$1"/*; do
    # Sprawdzenie, czy jest to właściwe pliki (nie katalogi)
    if [ -f "$file" ]; then
        # Sprawdzenie rozszerzenia pliku
        if [ "${file##*.}" == "$ext" ]; then
            # Pobranie rozmiaru pliku
            size=$(stat -c %s "$file")
            sum=$((sum + size))
        fi
    fi
done

# Wypisanie całkowitej sumy rozmiaru
echo "$sum"
