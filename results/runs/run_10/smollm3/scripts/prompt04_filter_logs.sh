#!/bin/bash

# Przypadek: jeśli użytkownik podał niepoprawną liczbę argumentów
if [ $# -ne 2 ]; then
    echo "Error: Incorrect number of arguments. Usage: $0 <logfile> <loglevel>" >&2
    exit 1
fi

# Przypadek: jeśli plik nie istnieje
if [ ! -f "$1" ]; then
    echo "Error: File does not exist" >&2
    exit 2
fi

# Przypadek: jeśli log level nie został podany
if [ -z "$2" ]; then
    echo "Error: Log level not provided" >&2
    exit 1
fi

# Przetwarzanie pliku logu
for line in "$1"; do
    if [[ "$line" =~ ^$2 ]]; then
        echo "$line"
    fi
done
