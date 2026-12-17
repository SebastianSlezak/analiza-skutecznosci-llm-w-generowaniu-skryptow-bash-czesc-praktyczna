#!/bin/bash

# Sprawdzenie liczby argumentów
if [ "$#" -ne 1 ]; then
    echo "Użycie: $0 <nazwa_procesu>"
    exit 1
fi

# Pobranie nazwy procesu z argumentu
process_name="$1"

# Zliczenie procesów, których komenda zawiera nazwę
count=$(ps -e -o cmd | grep -c "$process_name")

# Wyświetlenie wyniku
echo "$count"

# Sprawdzenie, czy znaleziono przynajmniej jeden proces
if [ "$count" -gt 0 ]; then
    exit 0
else
    exit 3
fi
