#!/bin/bash

# Sprawdzenie poprawności liczby argumentów
if [ $# -ne 3 ]; then
    echo "Błędna liczba argumentów! Użyj formularza: ./prompt09_backup_with_report.sh plik_z_listą_ścieżek_do_plików katalog_docelowy plik_raportu"
    exit 1
fi

# Inicjacja zmiennych
list_files="$1"
dest_dir="$2"
report_file="$3"

total_copied=0
total_missing=0

# Przechodzenie przez wszystkie wiersze w pliku z listą plików
while IFS= read -r line; do
    # Sprawdzenie czy plik istnieje
    if [ ! -f "$line" ]; then
        echo "MISSING: $line" >> "$report_file"
        total_missing=$((total_missing + 1))
    else
        # Kopiowanie pliku do katalogu docelowego
        cp "$line" "$dest_dir"
        if [ $? -eq 0 ]; then
            echo "COPIED: $line" >> "$report_file"
            total_copied=$((total_copied + 1))
        fi
    fi
done < "$list_files"

# Wypisanie liczby przetworzonych plików oraz liczby błędów (brak pliku)
echo "TOTAL=$((total_copied + total_missing)) ERRORS=$total_missing"
