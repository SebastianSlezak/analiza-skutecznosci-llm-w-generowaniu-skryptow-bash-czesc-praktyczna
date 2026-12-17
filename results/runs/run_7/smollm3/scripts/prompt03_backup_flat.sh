#!/bin/bash

# Sprawdzenie, czy argumenty zostały podane
if [ $# -ne 2 ]; then
    echo "Brak wymaganych argumentów" >&2
    exit 1
fi

source_dir="$1"
dest_dir="$2"

# Generowanie nazwy katalogu backup
date_var=$(date -d "now" +%Y%m%d)
backup_dir="$dest_dir/$date_var"

# Sprawdzenie, czy katalog backup nie już istnieje
if [ -d "$backup_dir" ]; then
    echo "Katalog backup już istnieje: $backup_dir" >&2
    exit 1
else
    mkdir -p "$backup_dir"
fi

# Czytanie i kopiowanie plików regularnych
count=0

for file in "$source_dir"/*; do
    if [ -f "$file" ]; then
        cp "$file" "$backup_dir"
        ((count++))
    fi
done

# Wypisanie licznika skopiowanych plików
echo "$count"
