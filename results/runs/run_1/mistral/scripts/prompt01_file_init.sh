#!/bin/bash

function file_init() {
    local file_path=$1

    if [ -z "$file_path" ]; then
        echo "Błędny argument: brak ścieżki do pliku."
        exit 1
    fi

    if [ ! -f "$file_path" ]; then
        echo "Plik nie istnieje, tworzę go."
        touch "$file_path"
        echo "INIT" >> "$file_path"
    else
        lines_count=$(wc -l < "$file_path")
        last_line=$(tail -n1 "$file_path")

        if [[ $last_line == "INIT" ]]; then
            echo "Plik już istnieje i zawiera linię INIT. Nic nie zrobione."
        else
            echo "Plik już istnieje. Dopisuję linię UPDATED."
            echo "UPDATED" >> "$file_path"
        fi
    fi

    lines_count_after=$(wc -l < "$file_path")
    echo "Liczba linii w pliku po operacji: $lines_count_after"
    exit 0
}

file_init "$1"
