#!/bin/bash

if [ -z "$1" ]; then
    echo "Użyj: ./prompt02_list_files.sh <sciezka_do_katalogu>"
    exit 2
fi

if [ ! -d "$1" ]; then
    echo "Nieistniejący katalog: $1"
    exit 2
fi

find "$1" -type f -not -name ".\*" | sort
