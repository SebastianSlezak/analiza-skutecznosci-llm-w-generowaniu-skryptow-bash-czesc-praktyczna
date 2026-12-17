#!/bin/bash

# Sprawdzenie liczby argumentów
if [ "$#" -ne 3 ]; then
    echo "Usage: $0 <list_file> <dest_dir> <report_file>"
    exit 1
fi

# Przypisanie argumentów do zmiennych
list_file=$1
dest_dir=$2
report_file=$3

# Inicjalizacja zmiennych
missing_count=0
copied_count=0
total_lines=0

# Przetwarzanie każdej linii z pliku listy
while IFS= read -r line; do
    total_lines=$((total_lines + 1))
    if [ -f "$line" ]; then
        cp "$line" "$dest_dir"
        if [ $? -eq 0 ]; then
            echo "COPIED: $line" >> "$report_file"
            ((copied_count++))
        fi
    else
        echo "MISSING: $line" >> "$report_file"
        ((missing_count++))
    fi
done < "$list_file"

# Wyświetlenie wyników
echo "TOTAL=$total_lines ERRORS=$missing_count"

exit 0
