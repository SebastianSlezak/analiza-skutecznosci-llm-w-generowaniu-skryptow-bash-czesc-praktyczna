#!/bin/bash

# Sprawdzenie liczby argumentów
if [ "$#" -ne 3 ]; then
    echo "Missing arguments" >&2
    exit 1
fi

# Pobranie nazwy pliku raportu
report="$2"
touch "$report"  # Utworzenie pliku raportu
> "$report"  # Czyszczenie pliku

# Pobranie listy ścieżek
lines=()
while IFS= read -r line; do
    lines+=("$line")
done < "$1"

# Zmienna do zliczania liczbę plików przetworzonych
total_files=0
# Zmienna do zliczania liczbę błędów (brak plików)
missing_count=0

# Przetwarzanie każdego pliku z listy
for file in "${lines[@]}"; do
    total_files=$((total_files + 1))
    # Sprawdzenie czy plik istnieje
    if ! [ -f "$file" ]; then
        printf "MISSING: %s\n" "$file" >> "$report"
        missing_count=$((missing_count + 1))
    else
        # Próba kopiowania pliku do celu
        if cp "$file" "$2"; then
            printf "COPIED: %s\n" "$file" >> "$report"
        else
            printf "FAILED: %s\n" "$file" >> "$report"
        fi
    fi
done

# Wypisanie totalnej liczby plików i błędów
printf "TOTAL=%d ERRORS=%d\n" $((total_files)) $((missing_count)) >> "$report"

# Wyjście z programu
exit 0
