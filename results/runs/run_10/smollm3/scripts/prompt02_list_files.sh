#!/bin/bash

# Próba odczytania ścieżki katalogu
if [[ ! -d "$1" ]]; then
    echo "Error: '$1' is not a directory" >&2
    exit 2
fi

# Wypisanie nazw plików regularnych w katalogu, posortowanych rosnąco, ignorując ukryte pliki
ls -1F "$1"
