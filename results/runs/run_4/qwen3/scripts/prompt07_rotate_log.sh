#!/bin/bash

# Sprawdzenie liczby argumentów
if [ "$#" -ne 2 ]; then
    echo "Usage: $0 <logfile> <maxsize>"
    exit 1
fi

logfile="$1"
max_size="$2"

# Pobranie rozmiaru pliku
size=$(stat -c "%s" "$logfile" 2>/dev/null)

# Sprawdzenie czy rozmiar przekracza maksymalny
if [ "$size" -gt "$max_size" ]; then
    original_file=$(basename "$logfile")
    dir=$(dirname "$logfile")
    timestamp=$(date +"%Y%m%d_%H%M%S")
    backup_file="$dir/$original_file.$timestamp"
    
    # Stworzenie kopii pliku
    cp "$logfile" "$backup_file" || {
        echo "Błąd podczas kopiowania pliku"
        exit 1
    }
    
    # Pusty plik
    > "$logfile" || {
        echo "Błąd podczas zerowania pliku"
        exit 1
    }
else
    echo "OK"
fi
