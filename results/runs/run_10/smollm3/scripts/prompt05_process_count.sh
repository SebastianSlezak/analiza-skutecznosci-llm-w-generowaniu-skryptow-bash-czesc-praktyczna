#!/bin/bash

# Sprawdzenie, czy udało się uzyskać jedną argument
if [ $# -ne 1 ]; then
    echo "Błędna liczba argumentów. Należy podać nazwę procesu jako jedyny argument."
    exit 1
fi

# Pobranie nazwy procesu
process_name="$1"

# Zliczenie procesów z podaną nazwą
count=$(ps -C "$process_name" | wc -l)

# Sprawdzenie, czy procesy found
if [ $count -gt 0 ]; then
    echo "Znalezione procesy:"
    ps -C "$process_name"
    exit 0
else
    echo "Nie znaleziono żadnego procesu z podanej nazwą."
    exit 3
fi
