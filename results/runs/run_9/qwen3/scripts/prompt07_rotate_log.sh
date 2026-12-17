#!/bin/bash

# Sprawdzenie liczby argumentów
if [ "$#" -ne 2 ]; then
    exit 1
fi

LOG_FILE="$1"
MAX_SIZE="$2"

# Pobranie rozmiaru pliku
current_size=$(stat -c %s "$LOG_FILE")

# Sprawdzenie, czy rozmiar przekracza maksymalny
if [ "$current_size" -gt "$MAX_SIZE" ]; then
    # Generowanie timestampu
    timestamp=$(date +"%Y%m%d_%H%M%S")
    # Tworzenie kopii pliku
    cp "$LOG_FILE" "$LOG_FILE.$timestamp"
    # Zerowanie oryginalnego pliku
    > "$LOG_FILE"
else
    echo "OK"
fi
