#!/bin/bash

# Sprawdzenie, czy podano odpowiednie liczbę argumentów
if [ $# -ne 2 ]; then
    echo "Użycie: $0 <sciezka_do_pliku_logu> <poziom_logowania>"
    exit 1
fi

# Sprawdzenie, czy plik istnieje
if [ ! -f "$1" ]; then
    echo "Plik $1 nie istnieje" >&2
    exit 2
fi

# Filtrowanie linii z pliku według podanego poziomu logowania
grep "^\[$2\]" "$1"
