#!/bin/bash

# Sprawdzanie czy podany argument jest ścieżką katalogu
if [ -z "$1" ] || ! [ -d "$1" ]; then
    echo "Error: Podaj poprawną ścieżkę katalogu" >&2
    exit 2
fi

# Sortowanie plików w katalogu rosnąco
find "$1" -type f -not -name ".*" | sort
