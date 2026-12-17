#!/bin/bash

# Sprawdzenie liczby argumentów
if [ "$#" -ne 2 ]; then
    echo "Użycie: $0 katalog_źródłowy katalog_docelowy"
    exit 1
fi

source_dir="$1"
dest_dir="$2"

# Tworzenie katalogu docelowego z datą
backup_dir="$dest_dir/backup_$(date +%Y%m%d)"
mkdir -p "$backup_dir" || { echo "Nie można utworzyć katalogu docelowego."; exit 1; }

# Skopiowanie tylko plików regularnych z katalogu źródłowego
find "$source_dir" -maxdepth 1 -type f -print0 | xargs -0 cp -f -- "$backup_dir/" || { echo "Błąd podczas kopiowania plików."; exit 1; }

# Liczenie skopiowanych plików
num_files=$(find "$source_dir" -maxdepth 1 -type f | wc -l)

echo "$num_files"
