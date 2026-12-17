#!/bin/bash

if [ "$#" -ne 3 ]; then
    echo "Użycie: ./prompt09_backup_with_report.sh <plik_z_sciezkami> <katalog_docelowy> <plik_raportu>"
    exit 1
fi

list_of_files=$1
destination_directory=$2
report_file=$3
total_count=0
errors_count=0

while IFS= read -r line; do
    source_file=$line

    if [ -f "$source_file" ]; then
        cp "$source_file" "$destination_directory"
        echo "COPIED: $source_file" >> $report_file
        total_count=$((total_count + 1))
    else
        echo "MISSING: $source_file" >> $report_file
        errors_count=$((errors_count + 1))
    fi
done <<< "$(cat $list_of_files)"

echo "TOTAL=$total_count ERRORS=$errors_count"
exit 0
