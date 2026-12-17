#!/bin/bash

# Sprawdzenie liczby argumentów
if [ "$#" -ne 1 ]; then
    echo "Użycie: $0 ścieżka_katalogu" >&2
    exit 1
fi

dir="$1"

# Sprawdzenie, czy podana ścieżka to istniejący katalog
if [ ! -d "$dir" ]; then
    echo "Błąd: Nie istnieje katalog $dir" >&2
    exit 2
fi

# Wypisanie nazw plików regularnych (nieukrytych), posortowanych rosnąco
find "$dir" -maxdepth 1 -type f -not -name '.*' -printf "%f\n" | sort
