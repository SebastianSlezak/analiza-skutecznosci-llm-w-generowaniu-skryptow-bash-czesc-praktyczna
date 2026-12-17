#!/bin/bash

# Sprawdzenie liczby argumentów
if [ "$#" -ne 2 ]; then
    echo "Usage: $0 <file_path> <max_size>"
    exit 1
fi

file_path="$1"
max_size="$2"

# Sprawdzenie, czy plik istnieje i jest plikiem
if [ ! -f "$file_path" ]; then
    echo "Error: File not found"
    exit 1
fi

# Pobranie rozmiaru pliku w bajtach
size=$(stat -c "%s" "$file_path")

# Porównanie rozmiaru z maksymalnym
if [ "$size" -gt "$max_size" ]; then
    # Utworzenie kopii pliku z timestampem
    timestamp=$(date +"%Y%m%d_%H%M%S")
    backup_file="${file_path}.${timestamp}"
    cp "$file_path" "$backup_file"
    
    # Zerowanie oryginalnego pliku
    > "$file_path"
else
    echo "OK"
fi
