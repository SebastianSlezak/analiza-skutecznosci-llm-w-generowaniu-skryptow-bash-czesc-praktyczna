#!/bin/bash

# Sprawdzenie liczby argumentów
if [ $# -ne 3 ]; then
    echo "Błędna liczba argumentów. Oczekiwano 3 argumentów: plik źródła, katalog docelowy i plik raportu." >&2
    exit 1
fi

source_file=$1
destination_dir=$2
report_file=$3

# Sprawdzenie, czy plik źródła istnieje
if [ ! -f "$source_file" ]; then
    echo "Błąd: plik źródła ${source_file} nie istnieje." >&2
    exit 1
fi

# Otworzenie pliku raportu w trybie dopisywania
> "$report_file"

# Zmienna zliczająca ścieżki przetworzone
total_processed=0

# Zmienna zliczająca błędy (pliki nieistniejące)
errors=0

# Przypisanie każdej linii pliku źródła do zmiennej
while IFS= read -r line; do
    source_path=$line
    # Sprawdzenie czy plik źródłowy istnieje
    if [ -f "$source_path" ]; then
        # Kopia pliku do katalogu docelowego
        cp "$source_path" "$destination_dir"
        # Zapisywanie raportu o poprawnej kopi
        echo "COPIED: $source_path" >> "$report_file"
        # Zwiększenie licznika ścieżek przetworzonych
        total_processed=$((total_processed + 1))
    else
        # Zapisywanie raportu o braku pliku
        echo "MISSING: $source_path" >> "$report_file"
        # Zwiększenie licznika błędów
        errors=$((errors + 1))
    fi
done < "$source_file"

# Wypisanie raportu z liczbą ścieżek i błędów
echo "TOTAL=$(printf "%d" $total_processed) ERRORS=$(printf "%d" $errors)" >> "$report_file"

# Wyjście z programu
exit 0
