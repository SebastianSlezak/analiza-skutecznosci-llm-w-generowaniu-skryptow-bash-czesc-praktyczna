#!/bin/bash

if [ -z "$1" ]; then
    echo "No file path provided."
    echo "Usage: $0 <config_file>"
    exit 2
fi

config_file="$1"

if [ ! -f "$config_file" ]; then
    echo "File '$config_file' not found."
    exit 2
fi

errors=0
line_number=1

while IFS='=' read -r key value; do
    if [[ -z "$key" || -z "$value" ]]; then
        echo "Invalid line format in file '$config_file', line $line_number: '$key=$value'" >&2
        errors=$((errors + 1))
    fi
    line_number=$((line_number + 1))
done < "$config_file"

if [ $errors -eq 0 ]; then
    echo "CONFIG_OK"
    exit 0
else
    echo "Invalid configuration found: $errors errors." >&2
    exit 4
fi
