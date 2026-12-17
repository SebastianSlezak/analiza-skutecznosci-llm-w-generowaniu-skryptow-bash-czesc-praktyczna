#!/bin/bash

# Funkcja zapisująca komunikat błędu do stderr
function show_error() {
    echo "$1" >&2
}

# Funkcja obliczająca sumę rozmiarów plików
function calculate_size() {
    local total=0
    for file in "$1"/*; do
        if [ -f "$file" ]; then
            name=$(basename "$file")
            if [[ $name == *$2* ]]; then
                size=$(stat -c %s "$file")
                total=$((total + size))
            fi
        fi
    done
    echo "$total"
}

# Sprawdzenie liczby argumentów
if [ $# -ne 2 ]; then
    show_error "Błędne liczne argumentów. Użyj: $0 <katalog> <rozszerzenie>"
    exit 2
fi

# Sprawdzenie czy katalog istnieje
if [ ! -d "$1" ]; then
    show_error "Katalog $1 nie istnieje"
    exit 2
fi

# Obliczanie sumy rozmiarów
total_size=$(calculate_size "$1" "$2")

# Wypisanie wyniku
echo "Suma rozmiarów plików o rozszerzeniu $2 w katalogu $1: $total_size bytes"

# Jeśli nie ma plików spełniających warunki
if [ $total_size -eq 0 ]; then
    show_error "Brak plików o rozszerzeniu $2 w katalogu $1"
fi
