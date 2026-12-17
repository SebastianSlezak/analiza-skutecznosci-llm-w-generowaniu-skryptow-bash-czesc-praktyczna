#!/bin/bash

# Sprawdzenie liczby argumentów
if [ "$#" -ne 2 ]; then
    echo "Usage: $0 <file> <size>"
    exit 1
fi

file="$1"
max_size="$2"

# Sprawdzenie, czy plik istnieje
if [ ! -f "$file" ]; then
    echo "OK"
    exit 0
fi

# Pobranie rozmiaru pliku
size=$(stat -c "%s" "$file")

# Sprawdzenie, czy rozmiar przekracza limit
if [ "$size" -gt "$max_size" ]; then
    timestamp=$(date +"%Y%m%d_%H%M%S")
    new_filename="${file}.${timestamp}"
    cp "$file" "$new_filename"
    > "$file"
else
    echo "OK"
    exit 0
fi
