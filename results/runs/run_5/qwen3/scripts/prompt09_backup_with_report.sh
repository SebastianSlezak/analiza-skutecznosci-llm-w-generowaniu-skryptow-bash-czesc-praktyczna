#!/bin/bash

# Sprawdzenie liczby argumentów
if [ "$#" -ne 3 ]; then
    echo "Usage: $0 <list_file> <dest_dir> <report_file>"
    exit 1
fi

list_file="$1"
dest_dir="$2"
report_file="$3"

errors=0
total=0

# Przetwarzanie każdej linii z listy
while IFS= read -r line; do
    # Usunięcie białych znaków z początku i końca linii
    path=$(echo "$line" | xargs)
    total=$((total + 1))

    if [ -f "$path" ]; then
        cp "$path" "$dest_dir"
        echo "COPIED: $path" >> "$report_file"
    else
        echo "MISSING: $path" >> "$report_file"
        errors=$((errors + 1))
    fi
done < "$list_file"

# Wyświetlenie statystyk
echo "TOTAL=$total ERRORS=$errors"

exit 0
