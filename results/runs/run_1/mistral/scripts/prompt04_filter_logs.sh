#!/bin/bash

# Sprawdzenie liczby argumentów
if [ "$#" -ne 2 ]; then
    echo "Użycie: $0 <ścieżka_do_pliku_logu> <poziom_logowania>"
    exit 1
fi

# Sprawdzenie istnienia pliku
if [ ! -f "$1" ]; then
    echo "Plik $1 nie istnieje" >&2
    exit 2
fi

# Pobranie poziomu logowania
poziom_logowania="$2"

# Regularne wyrażenie dla poziomu logowania
regex="^\[$poziom_logowania\]"

# Filtrowanie linii z pliku
grep -E "$regex" "$1"
