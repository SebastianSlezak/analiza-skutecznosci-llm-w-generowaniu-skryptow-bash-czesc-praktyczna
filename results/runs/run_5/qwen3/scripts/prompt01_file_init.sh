#!/bin/bash

# Sprawdzenie, czy podano argument
if [ -z "$1" ]; then
    exit 1
fi

file="$1"

# Sprawdzenie, czy plik istnieje i jest plikiem
if [ ! -f "$file" ]; then
    # Tworzenie pliku i wpisanie linii INIT
    echo "INIT" > "$file"
else
    # Dodanie linii UPDATED na koniec pliku
    echo "UPDATED" >> "$file"
fi

# Zliczenie liczby linii w pliku
lines=$(wc -l < "$file")
echo "$lines"

exit 0
