#!/bin/bash

if [ "$#" -ne 3 ]; then
    echo "Błędna liczba argumentów. Użyj: ./prompt09_backup_with_report.sh input_file target_directory report_file"
    exit 1
fi

input_file=$1
target_directory=$2
report_file=$3
errors=0
total=0

while IFS= read -r line; do
    if [ ! -f "$line" ]; then
        echo "MISSING: $line" >> "$report_file"
        errors=$((errors + 1))
    else
        cp "$line" "$target_directory"
        echo "COPIED: $line" >> "$report_file"
        total=$((total + 1))
    fi
done <<< "$(cat $input_file)"

echo "TOTAL=$total" >> "$report_file"
echo "ERRORS=$errors" >> "$report_file"

exit 0
