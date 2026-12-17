#!/bin/bash

# Sprawdzenie liczby parametrów
if [ "$#" -ne 1 ]; then
    echo "Błąd: Podaj ścieżkę katalogu." >&2
    exit 1
fi

# Pobranie ścieżki katalogu
dir="$1"

# Sprawdzenie, czy ścieżka wskazuje na katalog
if [ ! -d "$dir" ]; then
    echo "Błąd: Katalog nie istnieje." >&2
    exit 2
fi

# Wyświetlenie nazw regularnych plików (nie ukrytych) w kolejności alfabetycznej
find "$dir" -maxdepth 1 -type f -not -name '.*' | sort
