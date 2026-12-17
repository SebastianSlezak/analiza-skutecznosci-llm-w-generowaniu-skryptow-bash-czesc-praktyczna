#!/bin/bash

# Funkcja do sprawdzania poprawności wiersza konfiguracyjnego
function check_line() {
    local line="$1"

    if [[ $line =~ ^[A-Za-z0-9_-]+=[A-Za-z0-9_-]+$ ]]; then
        return 0
    else
        echo "Error: Incorrect format for line $LINENO: $line" >&2
        return 4
    fi
}

# Sprawdzanie argumentu
if [ "$#" -ne 1 ]; then
    echo "Usage: $0 <config_file>" >&2
    exit 1
fi

# Sprawdzanie czy plik istnieje
if [ ! -f "$1" ]; then
    echo "Error: Config file not found: $1" >&2
    exit 2
fi

# Sprawdzanie poprawności wierszy
unset error_count
while IFS= read -r line; do
    if ! check_line "$line"; then
        error_count=$((error_count+1))
    fi
done < "$1"

# Wypisywanie wyników
if [ "$error_count" -eq 0 ]; then
    echo "CONFIG_OK"
    exit 0
elif [ "$error_count" -gt 0 ]; then
    echo "Errors found: $error_count" >&2
    exit 4
else
    echo "Error: Internal error" >&2
    exit 5
fi
