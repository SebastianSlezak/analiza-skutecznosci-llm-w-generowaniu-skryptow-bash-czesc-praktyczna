#!/bin/bash

# Sprawdzenie liczby argumentów
if [ "$#" -ne 2 ]; then
    echo "Usage: $0 <file> <max_size>"
    exit 1
fi

FILE="$1"
MAX_SIZE="$2"

# Sprawdzenie istnienia pliku
if [ ! -f "$FILE" ]; then
    echo "OK"
    exit 0
fi

# Pobranie rozmiaru pliku
SIZE=$(stat -c %s "$FILE")

# Porównanie rozmiaru z maksymalnym
if [ "$SIZE" -gt "$MAX_SIZE" ]; then
    TIMESTAMP=$(date +"%Y%m%d_%H%M%S")
    cp "$FILE" "${FILE}.${TIMESTAMP}"
    > "$FILE"
    echo "OK"
else
    echo "OK"
fi
