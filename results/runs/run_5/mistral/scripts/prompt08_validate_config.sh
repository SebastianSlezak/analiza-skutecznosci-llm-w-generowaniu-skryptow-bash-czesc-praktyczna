#!/bin/bash

# Sprawdzenie, czy plik został podany jako argument
if [ $# -ne 1 ]; then
    echo "Podaj ścieżkę do pliku konfiguracyjnego" >&2
    exit 2
fi

# Sprawdzenie, czy plik istnieje
if [ ! -f "$1" ]; then
    echo "Plik $1 nie istnieje" >&2
    exit 2
fi

# Resetowanie licznika linii
linia=0

# Przejście przez cały plik i sprawdzenie każdej linii
while IFS= read -r line; do
    # Sprawdzenie, czy linia jest pusta
    if [ -z "$line" ]; then
        continue
    fi

    # Sprawdzenie, czy linia ma format NAZWA=wartość
    if [[ ! $line =~ ^[a-zA-Z0-9_]+=[a-zA-Z0-9_]*$ ]]; then
        # Wypisanie numeru i treści niezgodnej linii na stderr
        echo "Linia $((linia + 1)): $line" >&2
        exit 4
    fi

    # Zwiększenie licznika linii
    linia=$((linia + 1))
done < "$1"

# Wypisanie CONFIG_OK, jeśli wszystkie linie są poprawne i kończenie się kodem 0
echo "CONFIG_OK"
exit 0
