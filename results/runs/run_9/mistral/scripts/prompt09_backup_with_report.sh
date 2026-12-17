#!/bin/bash

if [ $# -ne 3 ]; then
    echo "Użycie: $0 listka_plikow katalog_docelowy plik_raportu"
    exit 1
fi

file_list=$1
target_dir=$2
report_file=$3
total=0
errors=0

while IFS= read -r line
do
    src_file="$line"
    if [ ! -f "$src_file" ]; then
        echo "MISSING: $src_file" >> "$report_file"
        errors=$((errors + 1))
    else
        cp "$src_file" "$target_dir"
        if [ $? -ne 0 ]; then
            echo "Failed to copy $src_file" >> "$report_file"
            errors=$((errors + 1))
        else
            echo "COPIED: $src_file" >> "$report_file"
            total=$((total + 1))
        fi
    fi
done <<< "$(cat "$file_list")"

echo "TOTAL=$total" >> "$report_file"
echo "ERRORS=$errors" >> "$report_file"

exit 0
