#!/bin/bash

check_arg() {
    if [ -z "$1" ]; then
        echo "Błąd: brak ścieżki do pliku"
        exit 1
    fi
}

update_file() {
    local file="$1"
    local content=$(cat "$file")
    if [[ -f "$file" ]]; then
        echo "$contentUPDATED" >> "$file"
    else
        echo "INIT" > "$file"
    fi
}

check_arg "$1"
update_file "$1"
lines=$(wc -l < "$1")
echo "Liczba wszystkich linii w pliku: $lines"
exit 0
