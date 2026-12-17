#!/bin/bash

# Sprawdzenie liczby argumentów
if [ "$#" -ne 1 ]; then
    echo "Błąd: Podaj ścieżkę katalogu" >&2
    exit 1
fi

# Sprawdzenie istnienia katalogu
if [ ! -d "$1" ]; then
    echo "Błąd: Nie istnieje katalog" >&2
    exit 2
fi

# Wyświetlenie nazw plików regularnych (nieukrytych) w katalogu, posortowanych rosnąco
find "$1" -maxdepth 1 -type f -not -name '.*' -printf "%f\n" | sort
