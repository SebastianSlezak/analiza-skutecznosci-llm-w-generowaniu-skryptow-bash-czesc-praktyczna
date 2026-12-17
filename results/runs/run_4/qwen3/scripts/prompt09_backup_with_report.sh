#!/bin/bash

# Sprawdzenie liczby argumentów
if [ "$#" -ne 3 ]; then
    echo "Usage: $0 <file_list> <dest_dir> <report_file>"
    exit 1
fi

file_list="$1"
dest_dir="$2"
report_file="$3"

total=0
errors=0

# Przetwarzanie każdej linii z pliku listy
while IFS= read -r line; do
    if [ -n "$line" ]; then
        total=$((total + 1))
        if [ -f "$line" ]; then
            # Sprawdzenie, czy kopiowanie powiodło się
            cp "$line" "$dest_dir" > /dev/null 2>&1
            if [ $? -eq 0 ]; then
                echo "COPIED: $line" >> "$report_file"
            fi
        else
            # Zapisanie informacji o braku pliku
            echo "MISSING: $line" >> "$report_file"
            errors=$((errors + 1))
        fi
    fi
done < "$file_list"

# Wyświetlenie statystyk
echo "TOTAL=$total ERRORS=$errors"

exit 0
