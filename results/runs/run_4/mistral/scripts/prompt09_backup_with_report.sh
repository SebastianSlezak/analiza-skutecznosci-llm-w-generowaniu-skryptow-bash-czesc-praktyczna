#!/bin/bash

# Sprawdzenie, czy poprawna liczba argumentów
if [ "$#" -ne 3 ]; then
    echo "Niepoprawna liczba argumentów. Wymagane: plik z listą ścieżek do plików, katalog docelowy i plik raportu."
    exit 1
fi

# Przechowywanie argumentów
files_list=$1
dest_dir=$2
report_file=$3

# Licznik
counter=0
errors=0

# Przechodzenie przez listę plików
while IFS= read -r file; do
    # Sprawdzenie, czy plik istnieje
    if [ ! -f "$file" ]; then
        echo "MISSING: $file" >> $report_file
        errors=$((errors + 1))
    else
        # Kopiowanie pliku do katalogu docelowego
        cp $file $dest_dir
        # Zapisanie informacji o kopiowaniu do raportu
        echo "COPIED: $file" >> $report_file
        counter=$((counter + 1))
    fi
done < $files_list

# Wypisanie liczbki przetworzonych plików oraz liczby błędów
echo "TOTAL=$counter ERRORS=$errors"
