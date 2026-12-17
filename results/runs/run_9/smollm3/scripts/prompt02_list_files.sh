#!/bin/bash

# Funkcja sprawdzająca, czy argument został podany
check_arg() {
    if [ $# -ne 1 ]; then
        echo "Używanie: $0 <katalog>" >&2
        exit 2
    fi
}

# Funkcja sprawdzająca, czy katalog istnieje
check_dir() {
    if ! [ -d "$1" ]; then
        echo "Błąd: Katalog nie istnieje" >&2
        exit 2
    fi
}

# Wypisanie plików regularnych, ignorując ukryte (zaczynające się na kropkę)
list_files() {
    find "$1" -type f -not -name '.*' -printf "%p\n" | sort
}

# Główna funkcja scriptu
main() {
    check_arg "$@"
    check_dir "$1"
    list_files "$1"
}

# Uruchamiamy funkcję główną
main "$@"
