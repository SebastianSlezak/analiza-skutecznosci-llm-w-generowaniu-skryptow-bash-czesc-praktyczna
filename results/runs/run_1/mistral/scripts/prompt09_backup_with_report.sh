#!/bin/bash

# Sprawdzenie liczby argumentów
if [ "$#" -ne 3 ]; then
    echo "Błędna liczba argumentów. Użyj: $0 plik_z_liste_plikow katalog_docelowy plik_raportu"
    exit 1
fi

# Zczytywanie listy plików z podanego pliku
IFS=$'\n'
while read -r line; do
    # Próba skopiowania każdego wskazanego pliku do katalogu docelowego
    dest_path="$2$line"
    if [ ! -e "$line" ]; then
        echo "MISSING: $line" >> "$3"
    elif cp -p "$line" "$dest_path" > /dev/null 2>&1; then
        echo "COPIED: $line" >> "$3"
    else
        echo "BŁĄD: Nie udało się skopiować pliku $line do katalogu $2" >> "$3"
    fi
done < "$1"

# Liczenie liczby przetworzonych ścieżek i błędów
total_lines=$(wc -l < "$1")
errors=$(grep 'MISSING:' "$3" | wc -l)

echo "TOTAL=$total_lines ERRORS=$errors"
exit 0
