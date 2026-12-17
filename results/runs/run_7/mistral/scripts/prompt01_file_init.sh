#!/bin/bash

# Sprawdza czy podano argument
if [ $# -ne 1 ]; then
    echo "Błąd: podaj ścieżkę do pliku tekstowego"
    exit 1
fi

# Sprawdza czy podana ścieżka istnieje
if [ ! -f "$1" ]; then
    touch "$1"
    echo "INIT" >> "$1"
    echo "Plik '$1' został utworzony i wpisano linię INIT."
else
    line_count=$(wc -l < "$1")
    last_line=$(tail -n1 "$1")

    # Jeśli ostatnia linia nie jest UPDATED, to dopisujemy ją
    if [ "$last_line" != "UPDATED" ]; then
        echo "UPDATED" >> "$1"
        new_line_count=$(wc -l < "$1")
        echo "Plik '$1' zaktualizowany, dodano linię UPDATED."
    else
        echo "Plik '$1' już istnieje, a ostatnia linia to UPDATED."
    fi

    # Wypisanie liczby wszystkich linii po wykonaniu operacji
    echo "Liczba linii w pliku '$1': $line_count"
    echo "Liczba linii po wykonaniu operacji: $new_line_count"
fi

exit 0
