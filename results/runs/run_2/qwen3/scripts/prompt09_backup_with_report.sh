#!/bin/bash

# Sprawdzenie liczby argumentów
if [ "$#" -ne 3 ]; then
    echo "Usage: $0 <list_file> <dest_dir> <report_file>"
    exit 1
fi

LIST_FILE=$1
DEST_DIR=$2
REPORT_FILE=$3

total=0
errors=0

# Przetwarzanie każdej ścieżki z pliku listy
while IFS= read -r path; do
    total=$((total + 1))
    if [ ! -f "$path" ]; then
        errors=$((errors + 1))
        echo "MISSING: $path" >> "$REPORT_FILE"
    else
        cp "$path" "$DEST_DIR/"
        echo "COPIED: $path" >> "$REPORT_FILE"
    fi
done < "$LIST_FILE"

# Wypisanie statystyk
echo "TOTAL=$total ERRORS=$errors"

exit 0
