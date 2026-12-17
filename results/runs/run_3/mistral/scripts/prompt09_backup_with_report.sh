#!/bin/bash

if [ "$#" -ne 3 ]; then
    echo "Błędna liczba argumentów! Użyj: ./prompt09_backup_with_report.sh <plik_z_sciezkami> <katalog_docelowy> <plik_raportu>"
    exit 1
fi

list_files=$1
target_dir=$2
report_file=$3
total_copied=0
total_missing=0

while IFS= read -r line
do
    if [ ! -f "$line" ]; then
        echo "MISSING: $line" >> $report_file
        total_missing=$((total_missing+1))
    else
        cp "$line" "$target_dir"
        echo "COPIED: $line" >> $report_file
        total_copied=$((total_copied+1))
    fi
done <<< "$(cat $list_files)"

echo "TOTAL=$total_copied ERRORS=$total_missing"
exit 0
