#!/bin/bash

# Funkcja do sprawdzenia czy katalog istnieje
function check_dir_exists() {
    if [ ! -d "$1" ]; then
        echo "Error: Directory does not exist." >&2
        return 2
    fi
}

# Funkcja do wyświetlania plików w katalogu posortowanych względem nazwy
function list_files_sorted() {
    find "$1" -type f -not -name '.*' -printf '%f\n' | sort
}

# Sprawdzanie czy podana ścieżka katalogu jest poprawna
if check_dir_exists "$1"; then
    list_files_sorted "$1"
else
    exit 2
fi
