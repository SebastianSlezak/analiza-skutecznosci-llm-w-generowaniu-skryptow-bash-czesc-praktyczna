#!/bin/bash

# Sprawdzenie liczby argumentów
if [ $# -ne 1 ]; then
    echo "Użycie: $0 <nazwa_pliku>"
    exit 1
fi

filename="$1"

# Sprawdzenie, czy podany plik istnieje
if [ ! -f "$filename" ]; then
    echo "Plik nie istnieje: $filename"
    exit 1
fi

# Sprawdzenie każdej linii pliku
while IFS= read -r line; do
    # Usunięcie wszystkich spacji z linii
    stripped_line="$(echo "$line" | tr -d '[:space:]')"
    
    # Jeśli linia po usunięciu spacji jest pusta, pomijamy
    if [ -z "$stripped_line" ]; then
        continue
    fi

    # Sprawdzenie, czy linia spełnia wymagania formatu
    if ! [[ "$line" =~ ^[^= ]+=[^= ]+$ ]]; then
        echo "Nieprawidłowa linia: $line"
        exit 1
    fi
done < "$filename"

# Jeśli wszystko jest w porządku
echo "Plik ma poprawny format."
