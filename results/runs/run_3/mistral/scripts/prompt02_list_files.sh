#!/bin/bash

# Sprawdzamy czy podana ścieżka katalogu jest poprawna
if [ ! -d "$1" ]; then
    echo "Error: The provided directory does not exist." >&2
    exit 2
fi

# Sprawdzamy czy katalog jest przypisany do zmiennej $1
if [ -z "$1" ]; then
    echo "Usage: $0 <directory>" >&2
    exit 1
fi

# Sortowanie nazw plików regularnych w katalogu rosnąco
find "$1" -type f -not -name '.*' | sort
