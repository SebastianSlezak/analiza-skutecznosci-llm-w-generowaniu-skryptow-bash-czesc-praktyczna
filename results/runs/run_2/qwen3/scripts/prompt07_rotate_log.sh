#!/bin/bash

# Sprawdzenie liczby argumentów
if [ "$#" -ne 2 ]; then
    exit 1
fi

FILE="$1"
MAX_SIZE="$2"

# Pobranie rozmiaru pliku w bajtach
size=$(stat -c "%s" "$FILE")

# Sprawdzenie, czy rozmiar przekracza maksymalny
if [ "$size" -gt "$MAX_SIZE" ]; then
    # Generowanie timestampu
    timestamp=$(date +"%Y%m%d_%H%M%S")
    # Skopiowanie pliku z nadpisaniem nazwą z timestampem
    cp "$FILE" "$FILE.$timestamp"
    # Zerowanie oryginalnego pliku
    > "$FILE"
else
    echo "OK"
fi
