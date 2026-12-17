#!/bin/bash

# Sprawdzenie liczby argumentów
if [ "$#" -ne 1 ]; then
    echo "Usage: $0 <directory>" >&2
    exit 1
fi

# Pobranie ścieżki katalogu
dir="$1"

# Sprawdzenie istnienia i typu katalogu
if [ ! -d "$dir" ]; then
    echo "Error: Directory does not exist." >&2
    exit 2
fi

# Wyświetlenie nazw plików regularnych, z wyłączeniem ukrytych, posortowanych rosnąco
find "$dir" -maxdepth 1 -type f -not -name '.*' | sort
