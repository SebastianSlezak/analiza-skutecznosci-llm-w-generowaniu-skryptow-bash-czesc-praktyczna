#!/bin/bash

if [ -z "$1" ]; then
    echo "Nie podano ścieżki katalogu" >&2
    exit 2
fi

path="$1"

if [ ! -d "$path" ]; then
    echo "Katalog '$path' nie istnieje" >&2
    exit 2
fi

find "$path" -type f -not -name '.*' | sort
