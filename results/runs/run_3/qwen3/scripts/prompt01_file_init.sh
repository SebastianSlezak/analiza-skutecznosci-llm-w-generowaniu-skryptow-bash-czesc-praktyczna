#!/bin/bash

# Sprawdzenie liczby argumentów
if [ $# -ne 1 ]; then
    echo "Usage: $0 <file_path>"
    exit 1
fi

file_path="$1"

# Sprawdzenie istnienia pliku
if [ ! -f "$file_path" ]; then
    # Tworzenie pliku i zapisanie linii INIT
    echo "INIT" > "$file_path"
else
    # Dodanie linii UPDATED na koniec pliku
    echo "UPDATED" >> "$file_path"
fi

# Liczenie linii w pliku i wypisanie na stdout
line_count=$(wc -l < "$file_path")
echo "$line_count"

# Zakończenie skryptu kodem wyjścia 0
exit 0
