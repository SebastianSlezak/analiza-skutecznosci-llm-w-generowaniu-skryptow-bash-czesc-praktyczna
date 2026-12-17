#!/bin/bash

# Sprawdzenie liczby argumentów
if [ $# -ne 1 ]; then
    exit 1
fi

file_path="$1"

# Sprawdzenie, czy plik istnieje
if [ ! -f "$file_path" ]; then
    # Tworzenie pliku i zapisanie linii "INIT"
    echo "INIT" > "$file_path"
else
    # Dodanie linii "UPDATED" na koniec pliku
    echo "UPDATED" >> "$file_path"
fi

# Liczenie liczb linii w pliku
line_count=$(wc -l < "$file_path")
echo "$line_count"

exit 0
