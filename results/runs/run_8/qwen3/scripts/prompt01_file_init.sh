#!/bin/bash

# Sprawdzanie poprawności liczby argumentów
if [ "$#" -ne 1 ]; then
    exit 1
fi

file_path="$1"

# Sprawdzanie istnienia pliku
if [ ! -f "$file_path" ]; then
    # Tworzenie pliku i wpisywanie linii INIT
    echo "INIT" > "$file_path"
else
    # Dodawanie linii UPDATED na koniec pliku
    echo "UPDATED" >> "$file_path"
fi

# Liczenie liczby linii w pliku
lines=$(wc -l < "$file_path")
echo "$lines"

exit 0
