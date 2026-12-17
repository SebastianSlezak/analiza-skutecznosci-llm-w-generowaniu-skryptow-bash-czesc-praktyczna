#!/bin/bash

# Sprawdzenie, czy podano poprawny argument
if [ $# -ne 1 ]; then
    echo "Błędny argument. Podaj ścieżkę do pliku."
    exit 1
fi

# Sprawdzenie czy plik istnieje
if [ ! -f "$1" ]; then
    echo "Plik nie istnieje. Tworze go i wpisuję INIT."
    touch "$1"
    echo "INIT" >> "$1"
else
    echo "Plik istnieje. Dopisuje UPDATED na koniec."
    echo "UPDATED" >> "$1"
fi

# Wyświetlenie liczby wszystkich linii w pliku
echo "Liczba wszystkich linii w pliku: $(wc -l < "$1")"

# Wypisanie kodu wyjścia 0
exit 0
