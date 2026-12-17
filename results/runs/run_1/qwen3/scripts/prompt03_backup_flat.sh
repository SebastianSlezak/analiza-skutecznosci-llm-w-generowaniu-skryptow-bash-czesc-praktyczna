#!/bin/bash

# Sprawdzenie liczby argumentów
if [ "$#" -ne 2 ]; then
    echo "Użycie: $0 <katalog źródłowy> <katalog docelowy>"
    exit 1
fi

source_dir="$1"
dest_dir="$2"

# Generowanie nazwy katalogu backup z datą
date_str=$(date +"%Y%m%d")
backup_dir="$dest_dir/backup_$date_str"

# Tworzenie katalogu docelowego
mkdir -p "$backup_dir"

# Liczba skopiowanych plików
count=0

# Kopiowanie plików
find "$source_dir" -maxdepth 1 -type f -print0 | while IFS= read -r -d '' file; do
    cp -f "$file" "$backup_dir/"
    count=$((count + 1))
done

# Wypisanie liczby skopiowanych plików
echo "$count"
