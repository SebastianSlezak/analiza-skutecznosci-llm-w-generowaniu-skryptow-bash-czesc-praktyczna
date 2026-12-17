#!/bin/bash

DIRECTORY="$1"

if [ ! -d "$DIRECTORY" ]; then
    echo "Błąd: Katalog nie istnieje." >&2
    exit 2
fi

find "$DIRECTORY" -maxdepth 1 -type f ! -name '.*' | sort
