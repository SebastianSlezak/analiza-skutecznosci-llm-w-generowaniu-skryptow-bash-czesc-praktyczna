#!/bin/bash

# Sprawdzanie czy skrypt otrzymał 2 argumenty
if [ "$#" -ne 2 ]; then
    echo "Użycie: $0 źródłowy_katalog docelowy_katalog"
    exit 1
fi

# Pobranie aktualnej daty
current_date=$(date +"%Y%m%d")

# Tworzenie katalogu backup w docelowym katalogu
mkdir -p $2/backup_$current_date

# Przechowanie ścieżek katalogów w zmiennych
src_dir=$1
dest_dir=$2/backup_$current_date

# Kopiowanie plików z źródłowego katalogu do katalogu backup
cp -r $src_dir/* $dest_dir

# Pobranie liczby skopiowanych plików
copied_files=$(ls -1 $dest_dir | wc -l)

# Wypisanie liczby skopiowanych plików
echo "Skopiowano $copied_files plików do $dest_dir"
