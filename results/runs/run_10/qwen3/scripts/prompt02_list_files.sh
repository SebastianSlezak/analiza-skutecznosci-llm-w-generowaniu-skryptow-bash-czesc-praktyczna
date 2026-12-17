#!/bin/bash

# Sprawdzenie, czy podany ślad to katalog
if [ ! -d "$1" ]; then
    echo "Error: Directory does not exist" >&2
    exit 2
fi

# Znajdowanie tylko regularnych plików, które nie są ukryte (nie zaczynają się od kropki)
find "$1" -maxdepth 1 -type f -not -name '.*' -print | sort
