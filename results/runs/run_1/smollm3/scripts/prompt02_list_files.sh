#!/bin/bash

# Ustawienia bash
# -u: Używa pamętna z adresem pliku (wymagane, aby znanie zmiennej zadeklarowane)
# -s: Skraca błędy z wyjścia
# -e: Uzegnaje błędny wyjście
# -o pipefail: Uzegnaje błędne wyjście z podany pip
# -x: Wyświetlę komendy zamiast ich wykonywać
# -n: Wymusza wykorzystywanie komend zamiast plików
# -v: Wyświetla wykonywanie komend

# Sprawdzenie argumentu
if [ $# -ne 1 ]; then
    echo "Error: Expected exactly one argument." >&2
    exit 2
fi

# Sprawdzenie czy argument jest katalogiem
if [ ! -d "$1" ]; then
    echo "Error: Directory '$1' does not exist." >&2
    exit 2
fi

# Wyświetlenie plików regularnych, ignorując ukryte, i posortowanie
find "$1" -type f ! -name '.*' -print0 | sort -z | while IFS= read -r -d $'\0'; do
    echo "$REPLY"
done
