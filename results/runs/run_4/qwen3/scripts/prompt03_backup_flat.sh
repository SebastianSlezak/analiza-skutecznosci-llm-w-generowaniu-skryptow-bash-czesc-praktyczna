#!/bin/bash

# Sprawdzenie liczby argumentów
if [ "$#" -ne 2 ]; then
    exit 1
fi

# Zmienne dla katalogów
src="$1"
dest="$2"

# Utworzenie katalogu docelowego z datą
dest_dir="$dest/backup_$(date +"%Y%m%d")"
mkdir -p "$dest_dir"

# Liczenie plików regularnych w katalogu źródłowym
file_count=$(find "$src" -type f -printf '.' | wc -c)

# Skopiowanie plików do katalogu docelowego
find "$src" -type f -exec cp -f {} "$dest_dir/" \;

# Wypisanie liczby skopiowanych plików
echo "$file_count"
