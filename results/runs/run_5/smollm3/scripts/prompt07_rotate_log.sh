#!/bin/bash

# Check if the correct number of arguments is provided
if [ $# -ne 2 ]; then
    echo "Błędna liczba argumentów" >&2
    exit 1
fi

# Verify if the first argument exists and is a regular file
if [ ! -f "$1" ]; then
    echo "Plik nie istnieje" >&2
    exit 1
fi

# Get the size of the log file in bytes
size=$(stat -c %s "$1")

# Check if the size exceeds the maximum size provided as the second argument
if [ $size -gt $(($2)) ]; then
    # Generate the new filename with the current date and time
    current_date=$(date -d "now" +%Y%m%d_%H%M%S)
    new_name="$1.${current_date}"
    new_path="${1%/*}/${new_name}"

    # Create the new file
    cp "$1" "$new_path"

    # Remove the original file
    rm "$1"
    echo "Kopia utworzona, plik oryginalny usunięty"
else
    echo "OK"
fi
