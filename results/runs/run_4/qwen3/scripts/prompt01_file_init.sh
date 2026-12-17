#!/bin/bash

# Sprawdzenie poprawności liczby argumentów
if [ $# -ne 1 ]; then
    exit 1
fi

file_path="$1"

# Sprawdzenie, czy plik nie istnieje
if [ ! -f "$file_path" ]; then
    echo "INIT" > "$file_path"
else
    echo "UPDATED" >> "$file_path"
fi

# Odczytanie liczby linii i wyświetlenie na standardowym wyjściu
lines=$(wc -l < "$file_path")
echo "$lines"

exit 0
