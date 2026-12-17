#!/bin/bash

# Sprawdzenie liczby argumentów
if [ $# -ne 2 ]; then
    echo "Użycie: $0 <ścieżka_do_pliku> <poziom>" >&2
    exit 1
fi

# Przypisanie argumentów
file="$1"
level="$2"

# Sprawdzenie istnienia pliku
if [ ! -f "$file" ]; then
    echo "Plik nie istnieje." >&2
    exit 2
fi

# Filtracja linii zaczynających się od [POZIOM]
grep -F "^$$${level}$$" "$file"
