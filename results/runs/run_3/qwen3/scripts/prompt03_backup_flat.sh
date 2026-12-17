#!/bin/bash

# Sprawdzenie liczby argumentów
if [ "$#" -ne 2 ]; then
    echo "Użycie: $0 katalog_źródłowy katalog_docelowy"
    exit 1
fi

source_dir="$1"
dest_dir="$2"

# Utworzenie katalogu docelowego w formacie backup_YYYYMMDD
backup_dir="$dest_dir/backup_$(date +%Y%m%d)"
mkdir -p "$backup_dir"

# Liczenie plików regularnych w katalogu źródłowym
file_count=$(find "$source_dir" -maxdepth 1 -type f | wc -l)

# Kopiowanie plików do katalogu backup
find "$source_dir" -maxdepth 1 -type f -print0 | xargs -0 cp -t "$backup_dir"

# Wyświetlenie liczby skopiowanych plików
echo "$file_count"
