#!/bin/bash

if [ -z "$1" ]; then
    echo "Błędny argument. Podaj ścieżkę do katalogu."
    exit 2
fi

if [ ! -d "$1" ]; then
    echo "Katalog nie istnieje."
    exit 2
fi

find "$1" -type f -not -name ".*" | sort
