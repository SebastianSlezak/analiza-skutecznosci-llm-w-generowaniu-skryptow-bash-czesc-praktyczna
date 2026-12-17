#!/bin/bash

# Sprawdzenie, czy argument jest poprawny
if [ $# -ne 1 ]; then
    echo "Błąd: Niepoprawna ilość argumentów." >&2
    exit 1
fi

# Sprawdzenie, czy plik istnieje
if [ ! -f "$1" ]; then
    # Plik nie istnieje - tworzenie pliku i wpisanie "INIT"
    echo "INIT" > "$1"
else
    # Plik istnieje - dopisanie "UPDATED"
    echo "UPDATED" >> "$1"
fi

# Liczba linii w pliku
line_count=$(wc -l < "$1")
echo "$line_count"

# Koniec programu z kodem 0
exit 0
