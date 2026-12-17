#!/bin/bash

# Sprawdzenie liczby argumentów
if [ $# -ne 3 ]; then
    echo "Użycie: $0 <plik_z_listą> <katalog_docelowy> <raport>"
    exit 1
fi

# Zmienne
file_list=$1
dest_dir=$2
report_file=$3

total=0
errors=0

# Przetwarzanie każdej ścieżki z pliku listy
while IFS= read -r path; do
    total=$((total + 1))
    if [ -f "$path" ]; then
        cp "$path" "$dest_dir/"
        echo "COPIED: $path" >> "$report_file"
    else
        echo "MISSING: $path" >> "$report_file"
        errors=$((errors + 1))
    fi
done < "$file_list"

# Wypisanie statystyk
echo "TOTAL=$total ERRORS=$errors"
exit 0
