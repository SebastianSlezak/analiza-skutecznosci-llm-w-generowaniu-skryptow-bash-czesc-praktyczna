#!/bin/bash

# Sprawdzenie liczby argumentów
if [ $# -ne 3 ]; then
    echo "Brak poprawnej liczby argumentów. Należy podać: <lista_plikow> <katalog_docelowy> <plik_raportu>"
    exit 1
fi

list_file="$1"
target_dir="$2"
report_file="$3"

total_processed=0
total_errors=0

# Przetwarzanie każdej linii z listy plików
for line in "$list_file"; do
    # Usuwanie białych znaków na początku i koncu
    path=$(echo "$line" | sed 's/^ *//; s/ *$//')

    total_processed=$((total_processed + 1))

    # Sprawdzenie czy plik istnieje
    if [ -f "$path" ]; then
        # Kopia pliku do katalogu docelowego
        cp "$path" "$target_dir"
    else
        # Jeśli plik nie istnieje, zapisywanie do raportu
        echo "MISSING: $path" >> "$report_file"
        ((total_errors++))
    fi
done

# Wypisanie liczb całkowitej ścieżek przetworzonych i błędów
echo "TOTAL=$total_processed ERRORS=$total_errors"

# Wypisanie wyniku na standardowe wyjście
echo "Zakończono proces. Liczba przetworzonych ścieżek: $total_processed, Liczba błędów: $total_errors"
