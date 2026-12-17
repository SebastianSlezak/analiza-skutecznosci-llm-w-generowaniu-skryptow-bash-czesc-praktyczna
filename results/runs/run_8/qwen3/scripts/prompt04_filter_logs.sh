#!/bin/bash

# Sprawdzenie, czy podano dokładnie dwa argumenty
if [ "$#" -ne 2 ]; then
    echo "Użycie: $0 <ścieżka_do_pliku> <prefiks>" >&2
    exit 1
fi

# Pobranie argumentów
file_path="$1"
log_level="$2"

# Sprawdzenie, czy plik istnieje
if [ ! -f "$file_path" ]; then
    echo "Plik nie istnieje." >&2
    exit 2
fi

# Wyszukiwanie wierszy zaczynających się od prefiksu [LOG_LEVEL]
grep "^$$[$log_level]$$" "$file_path"
