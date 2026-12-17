#!/bin/bash

# Sprawdzenie, czy argument został podany
if [ -z "$1" ]; then
    exit 2
fi

# Sprawdzenie, czy plik konfiguracyjny istnieje
if [ ! -f "$1" ]; then
    exit 2
fi

# Ustawienie zmiennej line i licznika linii
i=1
line=

# Odczytanie każdej linii pliku
while IFS= read -r -d ''; do
    if [ -n "$line" ]; then
        # Sprawdzenie, czy linia jest w formacie poprawnego konfiguracyjnego
        if ! [[ "$line" =~ ^\w+=[^ =]*$ ]]; then
            echo "Line $i: $line" >&2
            exit 4
        fi
    fi

    # Przeprowadzenie do następnego przebiegu pętli
    line="$REPLY"
    ((i++))
done < "$1"

# Wyświetlenie informacji, gdy wszystkie linie są poprawne
echo CONFIG_OK
exit 0
