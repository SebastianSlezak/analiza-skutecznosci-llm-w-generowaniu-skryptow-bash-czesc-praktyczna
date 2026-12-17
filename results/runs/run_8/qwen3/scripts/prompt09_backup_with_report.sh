#!/bin/bash

# Sprawdzenie liczby argumentów
if [ $# -ne 3 ]; then
    echo "Usage: $0 <list_file> <dest_dir> <report_file>"
    exit 1
fi

list_file="$1"
dest_dir="$2"
report_file="$3"

total=0
errors=0

# Odczyt plików z listy
while IFS= read -r line; do
    total=$((total + 1))
    if [ -f "$line" ]; then
        cp "$line" "$dest_dir"
        echo "COPIED: $line" >> "$report_file"
    else
        echo "MISSING: $line" >> "$report_file"
        errors=$((errors + 1))
    fi
done < "$list_file"

# Wyświetlenie statystyk
echo "TOTAL=$total ERRORS=$errors"

exit 0
