#!/bin/bash

# Sprawdzenie liczby argumentów
if [ "$#" -ne 2 ]; then
    exit 1
fi

src_dir="$1"
dest_dir="$2"

# Utworzenie katalogu docelowego z datą
backup_dir="$dest_dir/backup_$(date +%Y%m%d)"
mkdir -p "$backup_dir"

# Zliczenie plików regularnych w katalogu źródłowym
count=$(find "$src_dir" -maxdepth 1 -type f | wc -l)

# Skopiowanie plików do katalogu backup
find "$src_dir" -maxdepth 1 -type f -print0 | xargs -0 cp -f -- "$backup_dir/"

# Wyświetlenie liczby skopiowanych plików
echo "$count"
