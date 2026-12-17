#!/bin/bash

# Sprawdzenie liczby argumentów
if [ "$#" -ne 2 ]; then
    exit 1
fi

src_dir="$1"
dest_dir="$2"

# Utworzenie katalogu docelowego z datą
backup_date=$(date +%Y%m%d)
backup_dir="$dest_dir/backup_$backup_date"

mkdir -p "$backup_dir"

# Zliczenie plików regularnych w katalogu źródłowym
file_count=$(find "$src_dir" -maxdepth 1 -type f | wc -l)

# Skopiowanie plików do katalogu docelowego
find "$src_dir" -maxdepth 1 -type f -exec cp -f {} "$backup_dir" \;

# Wyświetlenie liczby skopiowanych plików
echo "$file_count"
