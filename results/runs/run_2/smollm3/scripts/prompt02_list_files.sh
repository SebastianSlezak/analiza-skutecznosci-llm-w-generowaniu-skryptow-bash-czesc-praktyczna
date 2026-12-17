#!/bin/bash

# Przyjmowanie jednego argumentu (ścieżki katalogu)
if [ $# -ne 1 ]; then
    echo "Error: No argument provided" >&2
    exit 2
fi

# Sprawdzenie czy argument jest poprawną ścieżką katalogu
if [ ! -d "$1" ]; then
    echo "Error: Directory '$1' does not exist" >&2
    exit 2
fi

# Lista plików regularnych w katalogu, ignorując ukryte (zaczynające się od kropki)
find "$1" -type f -not -name '.*' -print0 | sort -z | while IFS= read -r -d ''; do
    echo "$REPLY"
done
