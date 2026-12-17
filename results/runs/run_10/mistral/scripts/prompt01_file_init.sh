#!/bin/bash

# Sprawdzenie poprawności argumentu
if [ -z "$1" ]; then
    echo "Niepodano ścieżki do pliku!"
    exit 1
fi

# Sprawdzenie czy plik istnieje, jeśli nie to tworzy go
if ! [ -f "$1" ]; then
    echo "Plik nie istnieje, tworze go..."
    touch "$1"
    echo "INIT" >> "$1"
fi

# Jeśli plik istnieje, dopisuje na koniec linie UPDATED
echo >> "$1"
echo "UPDATED" >> "$1"

# Wyświetlenie liczby wszystkich linii w pliku
lines=$(wc -l < "$1")
echo "Liczba wszystkich linii w pliku: $lines"

# Zakończenie skryptu z kodem wyjścia 0
exit 0
