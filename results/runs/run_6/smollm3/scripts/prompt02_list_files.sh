#!/bin/bash

# Przypadek, jeśli argument nie jest katalogiem
if [ ! -d "$1" ]; then
    echo "Directory '$1' does not exist." >&2
    exit 2
fi

# Wypisanie tylko plików regularnych, posortowane rosnąco
find "$1" -type f -printf '%f\n' | sort
