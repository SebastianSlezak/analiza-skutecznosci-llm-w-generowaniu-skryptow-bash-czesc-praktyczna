#!/bin/bash

# Funkcja do wyświetlania komunikatu i zwrócenia kodu 5 jeżeli plik nie istnieje
function error_and_exit() {
    if [ ! -f "$1" ]; then
        echo "Error: File $1 not found." >&2
        return 5
    fi
}

# Sprawdzanie czy liczba argumentów jest większa od 0
if (( $# <= 0 )); then
    echo "Usage: $0 <file1> [<file2> ...]" >&2
    return 1
fi

# Przerzucanie argumentów do zmiennej dla późniejszego użycia
files=("$@")

# Pętla dla każdego pliku
for file in "${files[@]}"
do
    # Sprawdzanie czy plik istnieje i wywołanie funkcji error_and_exit jeżeli nie
    error_and_exit "$file"

    # Dodanie pliku do pola z wszystkimi liczbami
    all_numbers=($(grep -o '[0-9]\+' "$file" | sort -u))
done

# Wyświetlenie wszystkich liczb w sortowanym porządku
printf "%s\n" "${all_numbers[@]}"

# Zwrócenie kodu 0 jeżeli wszystkie pliki zostały przetworzone
exit 0
