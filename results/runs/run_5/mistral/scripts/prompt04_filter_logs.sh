#!/bin/bash

if [ "$#" -ne 2 ]; then
    echo "Uzycie: $0 <sciezka_do_pliku_logu> <poziom_logowania>"
    exit 1
fi

FILE="$1"
LEVEL="$2"

if [ ! -f "$FILE" ]; then
    echo "Plik $FILE nie istnieje" >&2
    exit 2
fi

grep -o "^\[${LEVEL}\]" "$FILE"
