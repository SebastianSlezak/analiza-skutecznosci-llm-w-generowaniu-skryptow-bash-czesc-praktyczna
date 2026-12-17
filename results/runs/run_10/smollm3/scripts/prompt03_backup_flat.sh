#!/bin/bash

# Przypadek braku argumentów
if [ $# -ne 2 ]; then
    echo "Skrypt potrzebuje dwóch argumentów." >&2
    exit 1
fi

# Zmienna źródłowa
source="$1"

# Zmienna docelowa
destination="$2"

# Zmienna data bieżąca
date=$(date +"%Y%m%d")

# Nazwa podkatalogu backup
backup_dir="$destination/$date/backup"

# Sprawdzenie, czy podkatalog backup już istnieje
if [ -e "$backup_dir" ]; then
    echo "Katalog backup już istnieje." >&2
    exit 1
fi

# Utworzenie podkatalogu backup
mkdir -p "$backup_dir"

# Kopiowanie plików regularnych z źródła do backup
find "$source" -type f -exec cp {} "$backup_dir" \; 2>/dev/null

# Liczba skopiowanych plików
num_files=$(find "$source" -type f -print0 -0 | while IFS= read -0 -r file; do echo "$file"; done | wc -l)
echo "Liczba skopiowanych plików: $num_files"
