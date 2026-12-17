#!/bin/bash

# Sprawdzenie, czy podano jedną argument
if [ $# -ne 1 ]; then
    echo "Błąd: Oczekiwano jednego argumentu." >&2
    exit 1
fi

# Pobranie ścieżki do pliku
file_path="$1"

# Sprawdzenie, czy plik już istnieje
if [ ! -f "$file_path" ]; then
    # Tworzenie pliku i dodanie linii "INIT"
    touch "$file_path"
    echo "INIT" >> "$file_path"
else
    # Dodanie linii "UPDATED" na koniec pliku
    echo "UPDATED" >> "$file_path"
fi

# Wyliczanie i wypisanie ilości linii w pliku
line_count=$(wc -l < "$file_path")
echo "$line_count"

# Koniec programu z kodem 0
exit 0
