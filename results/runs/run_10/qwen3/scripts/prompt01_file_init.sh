#!/bin/bash

# Sprawdzenie liczby argumentów
if [ "$#" -ne 1 ]; then
    exit 1
fi

file_path="$1"

# Sprawdzenie istnienia pliku
if [ ! -f "$file_path" ]; then
    echo "INIT" > "$file_path"
else
    echo "UPDATED" >> "$file_path"
fi

# Liczenie liczby linii w pliku
lines=$(wc -l < "$file_path")
echo "$lines"

exit 0
