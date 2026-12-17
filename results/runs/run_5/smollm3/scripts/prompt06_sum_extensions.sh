#!/bin/bash

# Pobranie argumentów
if [ $# -ne 2 ]; then
    echo "Błędne argumenty. Używaj: $0 <katalog> <rozszerzenie>"
    exit 1
fi

# Pobranie katalogu i rozszerzenia
directory="$1"
extension="$2"

# Sprawdzenie czy katalog istnieje
if [ ! -d "$directory" ]; then
    echo "Katalog $directory nie istnieje" >&2
    exit 2
fi

# Inicjalizacja zmiennej rozmiaru totalnego
total=0

# Przegladanie katalogu
for file in "$directory"/*; do
    # Sprawdzenie, czy plik jest plikiem
    if [ -f "$file" ]; then
        # Sprawdzenie, czy rozszerzenie pliku odpowiada rozszerzeniu
        if [ "${file##*.}" = "$2" ]; then
            # Pobranie rozmiaru pliku
            size=$(stat -c %s "$file")
            # Dodanie rozmiaru do totalu
            total=$((total + size))
        fi
    fi
done

# Wypisanie całkowitego rozmiaru
echo "$total"

# Koniec programu
exit 0
