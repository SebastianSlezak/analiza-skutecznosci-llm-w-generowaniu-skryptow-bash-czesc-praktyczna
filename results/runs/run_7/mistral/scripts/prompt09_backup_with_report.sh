#!/bin/bash

# Sprawdzenie poprawności liczby argumentów
if [ "$#" -ne 3 ]; then
    echo "Błędna liczba argumentów. Użyj: ./prompt09_backup_with_report.sh <plik_listy> <katalog_docelowy> <plik_raportu>"
    exit 1
fi

# Przechowanie argumentów
list_file=$1
target_dir=$2
report_file=$3

# Licznik ścieżek przetworzonych i błędów
total_paths=0
errors=0

# Przeczytanie pliku z listą ścieżek do plików
while IFS= read -r path; do
    # Sprawdzenie czy plik istnieje
    if [ ! -f "$path" ]; then
        echo "MISSING: $path" >> $report_file
        errors=$((errors+1))
    else
        # Skopiowanie pliku do katalogu docelowego
        cp "$path" "$target_dir"
        echo "COPIED: $path" >> $report_file
        total_paths=$((total_paths+1))
    fi
done < "$list_file"

# Wypisanie całkowitej liczby ścieżek przetworzonych oraz liczby błędów (brak pliku)
echo "TOTAL=$total_paths" >> $report_file
echo "ERRORS=$errors" >> $report_file

exit 0
