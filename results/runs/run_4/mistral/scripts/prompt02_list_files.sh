#!/bin/bash

# Sprawdzenie, czy podany argument jest ścieżką katalogu
if [ -z "$1" ] || [ ! -d "$1" ]; then
    echo "Błąd: Podana ścieżka nie jest katalogiem" >&2
    exit 2
fi

# Odczytywanie plików regularnych w katalogu i sortowanie ich nazw
find "$1" -type f -not -name '.*' | sort
