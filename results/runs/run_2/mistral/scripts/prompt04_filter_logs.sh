#!/bin/bash

if [ "$#" -ne 2 ]; then
    echo "Użycie: $0 <sciezka_do_pliku_logu> <poziom_logowania>"
    exit 1
fi

if [ ! -f "$1" ]; then
    echo "Plik $1 nie istnieje"
    exit 2
fi

LOG_LEVEL="$2"

grep -E "^\[$LOG_LEVEL\]" "$1"
