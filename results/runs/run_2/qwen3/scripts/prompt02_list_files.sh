#!/bin/bash

# Pobierz ścieżkę katalogu z argumentu
dir="$1"

# Sprawdź, czy katalog istnieje
if [ ! -d "$dir" ]; then
    echo "Błąd: Katalog nie istnieje." >&2
    exit 2
fi

# Wypisz nazwy plików regularnych w katalogu, ignorując ukryte pliki, i posortuj je rosnąco
find "$dir" -maxdepth 1 -type f -not -name '.*' | sort
