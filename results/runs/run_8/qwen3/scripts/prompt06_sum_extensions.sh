#!/bin/bash

# Sprawdzenie, czy podano dokładnie dwa argumenty
if [ "$#" -ne 2 ]; then
    echo "Użycie: $0 <katalog> <rozszerzenie>" >&2
    exit 1
fi

# Sprawdzenie, czy katalog istnieje
if [ ! -d "$1" ]; then
    echo "Błąd: Katalog nie istnieje" >&2
    exit 2
fi

# Inicjalizacja sumy
sum=0

# Znalezienie wszystkich plików o danym rozszerzeniu w katalogu (bez podkatalogów)
find "$1" -maxdepth 1 -type f -name "*.${2}" -print0 | while IFS= read -r -d '' file; do
    # Pobranie rozmiaru pliku w bajtach
    size=$(stat -c "%s" "$file")
    # Dodanie rozmiaru do sumy
    sum=$((sum + size))
done

# Wypisanie sumy na standardowe wyjście
echo "$sum"
