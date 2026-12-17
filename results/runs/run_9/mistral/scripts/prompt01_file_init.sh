#!/bin/bash

# Sprawdzenie, czy podany argument jest dostępny
if [ "$#" -ne 1 ]; then
    echo "Błąd: Oczekiwano jednego argumentu"
    exit 1
fi

# Zmienna $1 przechowuje podany argument
path=$1

# Sprawdzenie, czy plik istnieje
if [ ! -f "$path" ]; then
    # Jeżeli plik nie istnieje, tworzy go i dodaje linię INIT
    echo "INIT" > $path
fi

# Dodaje linię UPDATED na koniec pliku
echo "UPDATED" >> $path

# Liczenie liczby wszystkich linii w pliku
line_count=$(wc -l < $path)

# Wyświetlenie liczby linii w pliku
echo "Liczba linii w pliku: $line_count"

# Zakończenie skryptu z kodem wyjścia 0
exit 0
