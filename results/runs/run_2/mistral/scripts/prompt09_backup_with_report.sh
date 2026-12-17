#!/bin/bash

# Sprawdzenie czy podano trzy argumenty
if [ $# -ne 3 ]; then
    echo "Nieprawidłowa liczba argumentów! Użyj: ./prompt09_backup_with_report.sh list_of_files target_directory report_file"
    exit 1
fi

# Zmienne
list_of_files=$1
target_directory=$2
report_file=$3

# Wyliczenie liczby linii w pliku listy
lines=$(wc -l < $list_of_files)

# Uruchomienie skryptu i zapisanie do pliku raportu
echo "TOTAL=$lines" > $report_file
echo "ERRORS=0" >> $report_file

counter=0

while read line
do
    # Sprawdzenie czy plik istnieje i skopiowanie go do katalogu docelowego
    if [ -f $line ]; then
        cp $line $target_directory
        counter=$((counter+1))
        echo "COPIED: $line" >> $report_file
    else
        echo "MISSING: $line" >> $report_file
        counter=$((counter+1))
        let "errors=errors+1"
    fi
done < $list_of_files

# Zapisanie liczby błędów w pliku raportu
echo "ERRORS=$errors" >> $report_file

# Wypisanie wyników
echo "TOTAL=$lines"
echo "ERRORS=$errors"

# Zwrócenie kodu wyjścia 0
exit 0
