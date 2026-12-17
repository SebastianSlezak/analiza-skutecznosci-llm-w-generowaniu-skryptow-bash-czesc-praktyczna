#!/bin/bash

# Sprawdzenie liczby argumentów
if [ "$#" -ne 2 ]; then
    echo "Użycie: $0 <katalog źródłowy> <katalog docelowy>"
    exit 1
fi

src_dir="$1"
dest_dir="$2"

# Generowanie nazwy podkatalogu z datą
date_str=$(date +%Y%m%d)
dest_subdir="$dest_dir/backup_$date_str"

# Tworzenie podkatalogu w katalogu docelowym
mkdir -p "$dest_subdir"

# Liczenie plików regularnych w katalogu źródłowym
count=$(find "$src_dir" -maxdepth 1 -type f | wc -l)

# Skopiowanie plików do podkatalogu
find "$src_dir" -maxdepth 1 -type f -exec cp -f {} "$dest_subdir"/ \;

# Wypisanie liczby skopiowanych plików
echo "Skopiowano $count plików."
