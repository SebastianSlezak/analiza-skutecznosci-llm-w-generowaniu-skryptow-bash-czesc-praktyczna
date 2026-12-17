#!/bin/bash

validate_config() {
    local config_file="$1"
    local line_number=1
    local invalid_line=""

    if [ ! -f "$config_file" ]; then
        echo "Plik konfiguracyjny nie istnieje" >&2
        return 2
    fi

    while IFS='=' read -r key value; do
        if [[ -z "$key" || -z "$value" ]]; then
            if [[ -n "$invalid_line" ]]; then
                echo "Linia ${line_number}: ${invalid_line}" >&2
            fi
            invalid_line="$key=$value"
        fi
        line_number=$((line_number+1))
    done < "$config_file"

    if [[ -n "$invalid_line" ]]; then
        echo "Konfiguracja niezgodna z formatem" >&2
        echo "Linia ${line_number}: ${invalid_line}" >&2
        return 4
    else
        echo "CONFIG_OK"
        return 0
    fi
}

if [[ $# -ne 1 ]]; then
    echo "Użycie: $0 <ścieżka_do_pliku_konfiguracyjnego>" >&2
    exit 3
fi

validate_config "$1"
