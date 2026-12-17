#!/bin/bash

line_number=0

while IFS= read -r line; do
    line_number=$((line_number + 1))
    stripped_line=$(echo "$line" | tr -d '[:space:]')

    # Sprawdzenie, czy linia jest pusta (po usunięciu spacji)
    if [[ -z "$stripped_line" ]]; then
        echo "Line $line_number: $line" >&2
        exit 4
    fi

    # Sprawdzenie, czy linia ma format NAME=value bez spacji wokół znaku '='
    if [[ ! "$line" =~ ^[^= ]+=[^ ]+$ ]]; then
        echo "Line $line_number: $line" >&2
        exit 4
    fi
done

# W przypadku pustego wejścia, skrypt kończy się bez błędów
exit 0
