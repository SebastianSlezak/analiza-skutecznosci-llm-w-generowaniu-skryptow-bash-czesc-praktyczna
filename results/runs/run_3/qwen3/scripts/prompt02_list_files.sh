#!/bin/bash

# Sprawdzenie, czy podano argument i czy jest to katalog
if [ ! -d "$1" ]; then
    echo "Error: Directory does not exist." >&2
    exit 2
fi

# Wypisanie nazw plików regularnych (nieukrytych) w katalogu, posortowanych alfabetycznie
find "$1" -maxdepth 1 -type f -not -name '.*' -printf "%f\n" | sort
