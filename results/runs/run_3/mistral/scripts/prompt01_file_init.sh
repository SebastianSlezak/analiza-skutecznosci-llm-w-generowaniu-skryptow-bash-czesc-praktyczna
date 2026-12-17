#!/bin/bash

# Sprawdzanie poprawności liczby argumentów
if [ "$#" -ne 1 ]; then
    echo "Błędny argument - podaj ścieżkę do pliku tekstowego."
    exit 1
fi

# Sprawdzanie czy plik istnieje
if [ ! -f "$1" ]; then
    # Jeżeli plik nie istnieje, tworzymy go i wpisujemy linię INIT
    echo "Plik $1 nie istnieje, tworzę go i wpisuję linię INIT."
    touch "$1"
    echo "INIT" >> "$1"
else
    # Jeżeli plik istnieje, dopisujemy na końcu linię UPDATED
    echo "Plik $1 już istnieje, dopiszę linię UPDATED."
    echo "UPDATED" >> "$1"
fi

# Liczenie wszystkich linii w pliku
lines=$(cat "$1" | wc -l)

# Wyświetlenie liczby wszystkich linii w pliku po wykonaniu operacji
echo "Liczba wszystkich linii w pliku po wykonaniu operacji: $lines"

# Zakończenie skryptu z kodem wyjścia 0 przy poprawnym działaniu
exit 0
