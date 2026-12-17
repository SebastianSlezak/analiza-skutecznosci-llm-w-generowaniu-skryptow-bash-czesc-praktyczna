#!/bin/bash

# Sprawdzenie liczby argumentów
if [ $# -ne 2 ]; then
    echo "Error: expected 2 arguments" >&2
    exit 1
fi

# Stworzenie katalogu backup w katalogu docelowym
mkdir -p "$2/backup_$(date +'%Y%m%d')"

# Skopiowanie wszystkich plików regularnych z katalogu źródełowego
find "$1" -type f -exec cp -v "$1/{}" "$2/backup_YYYYMMDD/{}" \;

# Liczenie liczbę skopiowanych plików
num_files=$(find "$1" -type f -print | wc -l)
echo "$num_files"
