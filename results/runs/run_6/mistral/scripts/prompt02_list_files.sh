#!/bin/bash

if [ -z "$1" ]; then
    echo "Użytkownik musi podać ścieżkę katalogu jako argument!"
    exit 2
fi

find "$1" -type f ! -name ".*" | sort
