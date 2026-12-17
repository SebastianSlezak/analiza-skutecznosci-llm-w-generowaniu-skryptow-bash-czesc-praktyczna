#!/bin/bash

# Sprawdzenie, czy podano dokładnie dwa argumenty
if [ "$#" -ne 2 ]; then
    exit 1
fi

# Przypisanie argumentów
source_dir="$1"
dest_dir="$2"

# Utworzenie nazwy katalogu backup z datą
backup_date=$(date +%Y%m%d)
backup_dir="$dest_dir/backup_$backup_date"

# Utworzenie katalogu backup w katalogu docelowym
mkdir -p "$backup_dir"

# Liczenie liczby plików regularnych w katalogu źródłowym
file_count=$(find "$source_dir" -maxdepth 1 -type f | wc -l)

# Skopiowanie plików regularnych do katalogu backup
find "$source_dir" -maxdepth 1 -type f -exec cp -f {} "$backup_dir"/ \;

# Wyświetlenie liczby skopiowanych plików
echo "$file_count"
