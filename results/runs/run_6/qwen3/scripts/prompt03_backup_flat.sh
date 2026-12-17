#!/bin/bash

# Sprawdzenie liczby argumentów
if [ "$#" -ne 2 ]; then
    echo "Użycie: $0 katalog_źródłowy katalog_docelowy"
    exit 1
fi

source_dir="$1"
target_dir="$2"

# Tworzenie katalogu docelowego z datą
date_str=$(date +%Y%m%d)
backup_dir="$target_dir/backup_$date_str"
mkdir -p "$backup_dir"

# Liczenie i kopiowanie plików regularnych z katalogu źródłowego
count=$(find "$source_dir" -maxdepth 1 -type f | wc -l)
find "$source_dir" -maxdepth 1 -type f -exec cp -f {} "$backup_dir/" \;

# Wypisanie liczby skopiowanych plików
echo "Skopiowano $count plików"
