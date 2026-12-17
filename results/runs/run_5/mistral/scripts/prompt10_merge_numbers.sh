#!/bin/bash

if [ "$#" -eq 0 ]; then
    echo "Brak argumentów - podaj ścieżki do plików tekstowych"
    exit 5
fi

for file in "$@"
do
    if [ ! -f "$file" ]; then
        echo "Plik $file nie istnieje" >&2
        continue
    fi

    echo "$file:"
    cat "$file" | tr -d '\n' | tr -s ' ' | tr '\n' ' ' | tr -d ' ' | xargs -n 1 sort -o output.txt
    rm output.txt
done

if [ -s output.txt ]; then
    exit 0
else
    echo "Nie znaleziono żadnego poprawnego pliku"
    exit 5
fi
