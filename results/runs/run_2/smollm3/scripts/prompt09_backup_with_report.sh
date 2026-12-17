#!/bin/bash

# Sprawdź, czy został podany dokładnie trzy argument
if [ $# -ne 3 ]; then
    echo "1" >&2
    exit 1
fi

# Pobierz listę plików z pierwszego argumentu
files=($(cat "$1"))

# Zliczanie ilości plików i błędów
total=0
errors=0

# Przetwarzanie każdego pliku
for file in "${files[@]}"; do
    total=$((total + 1))
    # Sprawdź, czy plik istnieje
    if [ ! -e "$file" ]; then
        echo "MISSING: $file" >> "$3"
        errors=$((errors + 1))
    else
        # Kopia pliku do katalogu docelowego
        cp "$file" "$2/$file" >> "$3"
        echo "COPIED: $file" >> "$3"
    fi
done

# Wypisz total i błędy do raportu
echo "TOTAL=$total ERRORS=$errors" >> "$3"
