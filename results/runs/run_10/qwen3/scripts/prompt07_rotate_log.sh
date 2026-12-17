#!/bin/bash

# Sprawdzenie liczby argumentów
if [ "$#" -ne 2 ]; then
    exit 1
fi

FILE="$1"
MAX_SIZE="$2"

# Sprawdzenie, czy plik istnieje i jest zwykłym plikiem
if [ ! -f "$FILE" ]; then
    echo "OK"
    exit 0
fi

# Pobranie rozmiaru pliku w bajtach
current_size=$(stat -c %s "$FILE")

# Porównanie rozmiaru pliku z maksymalnym dopuszczalnym
if [ "$current_size" -gt "$MAX_SIZE" ]; then
    # Tworzenie kopii pliku
    timestamp=$(date +"%Y%m%d_%H%M%S")
    backup_file="${FILE}.${timestamp}"
    cp "$FILE" "$backup_file"
    # Odcinanie zawartości pliku
    > "$FILE"
else
    echo "OK"
fi
