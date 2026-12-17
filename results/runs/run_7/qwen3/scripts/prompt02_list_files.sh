#!/bin/bash

# Sprawdzenie liczby argumentów
if [ "$#" -ne 1 ]; then
    echo "Użycie: $0 <ścieżka_katalogu>" >&2
    exit 1
fi

dir="$1"

# Sprawdzenie, czy podany ślad jest katalogiem
if [ ! -d "$dir" ]; then
    echo "Błąd: Katalog nie istnieje." >&2
    exit 2
fi

# Wypisanie nazw plików regularnych, z wyjątkiem ukrytych, posortowanych rosnąco
find "$dir" -maxdepth 1 -type f -not -name '.*' -print | sort
