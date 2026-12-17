#!/bin/bash

# Sprawdzenie liczby argumentów
if [ $# -ne 2 ]; then
    echo "Usage: $0 <directory> <extension>" >&2
    exit 1
fi

dir="$1"
ext="$2"

# Sprawdzenie istnienia katalogu
if [ ! -d "$dir" ]; then
    echo "Error: Directory $dir does not exist." >&2
    exit 2
fi

# Obliczenie łącznego rozmiaru plików z rozszerzeniem
find "$dir" -maxdepth 1 -type f -name "*.$ext" -printf "%s\n" | awk '{sum += $1} END {print sum}'
