#!/bin/bash

# Sprawdzenie liczby argumentów
if [ "$#" -ne 3 ]; then
    echo "Usage: $0 <source_file> <dest_dir> <report_file>"
    exit 1
fi

source_file="$1"
dest_dir="$2"
report_file="$3"

total=0
errors=0

# Przetwarzanie każdej linii z pliku źródłowego
while IFS= read -r line; do
    # Usunięcie białych znaków z początku i końca linii
    trimmed_line=$(echo "$line" | xargs)
    if [ -n "$trimmed_line" ]; then
        source_path="$trimmed_line"
        total=$((total + 1))
        # Sprawdzenie, czy plik istnieje
        if [ -f "$source_path" ]; then
            cp "$source_path" "$dest_dir/"
            echo "COPIED: $source_path" >> "$report_file"
        else
            echo "MISSING: $source_path" >> "$report_file"
            errors=$((errors + 1))
        fi
    fi
done < "$source_file"

# Wyświetlenie podsumowania
echo "TOTAL=$total ERRORS=$errors"

exit 0
