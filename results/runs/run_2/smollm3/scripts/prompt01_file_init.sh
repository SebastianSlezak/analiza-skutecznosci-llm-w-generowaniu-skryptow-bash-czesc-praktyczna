#!/bin/bash

# Ustawienie warunku, jeśli nie podano jednego argumentu
if [ $# -ne 1 ]; then
    echo "Błędna ilość argumentów." >&2
    exit 1
fi

# Utworzenie pliku i wpisanie linii "INIT", jeśli plik nie istnieje
if [ ! -e "$1" ]; then
    echo "INIT" > "$1"
else
    # Dopisanie linii "UPDATED" na koniec pliku
    echo "UPDATED" >> "$1"
fi

# Liczenie liczby linii w pliku
line_count=$(wc -l < "$1")

# Wypisanie liczby linii
echo "$line_count"

# Koniec skryptu z kodem wyjścia 0
exit 0
