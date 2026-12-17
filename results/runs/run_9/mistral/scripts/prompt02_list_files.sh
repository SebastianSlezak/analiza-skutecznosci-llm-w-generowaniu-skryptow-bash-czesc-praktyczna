#!/bin/bash

if [ -z "$1" ]; then
    echo "Podaj ścieżkę katalogu" >&2
    exit 1
fi

if [ ! -d "$1" ]; then
    echo "Katalog nie istnieje" >&2
    exit 2
fi

find "$1" -type f -not \( -name ".\*" \) | sort
