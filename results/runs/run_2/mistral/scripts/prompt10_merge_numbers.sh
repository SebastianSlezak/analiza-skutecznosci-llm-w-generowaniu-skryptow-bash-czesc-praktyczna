#!/bin/bash

if [ $# -eq 0 ]; then
    echo "Brak podanych argumentów - ścieżek do plików."
    exit 5
fi

numbers=()

for file in "$@"
do
    if find "$file" -type f >/dev/null 2>&1; then
        while IFS= read -r line
        do
            if grep -q '[0-9]*' <<< "$line"; then
                numbers+=("$line")
            fi
        done < "$file"
    else
        echo "Plik '$file' nie istnieje." >&2
    fi
done

if [ ${#numbers[@]} -eq 0 ]; then
    echo "Nie znaleziono żadnego poprawnego pliku."
    exit 5
fi

sort -o /dev/stdout <<< "${numbers[@]}"
