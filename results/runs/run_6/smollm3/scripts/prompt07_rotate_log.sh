#!/bin/bash

# Sprawdzenie liczby argumentów
if [ $# -ne 2 ]; then
    echo "Błędna liczba argumentów. Należy podać ścieżkę do pliku logu i maksymalny rozmiar w bajtach." >&2
    exit 1
fi

file="$1"
max_size="$2"

# Pobranie rozmiaru pliku
size=$(stat -c %s "$file")

# Sprawdzenie czy rozmiar przekracza maksymalny
if [ "$size" -gt "$max_size" ]; then
    # Generowanie nazwy nowego pliku logu
    new_log=$(dirname "$file")/$(date --date='now' +%Y%m%d_%H%M%S)
    
    # Zerowanie nowego pliku
    echo "" > "$new_log"
    
    # Zerowanie oryginalnego pliku
    truncate -s 0 "$file"
    
    # Wypisanie komunikatu
    echo "Użyto: $new_log"
else
    # Wypisanie komunikatu OK
    echo "OK"
fi
