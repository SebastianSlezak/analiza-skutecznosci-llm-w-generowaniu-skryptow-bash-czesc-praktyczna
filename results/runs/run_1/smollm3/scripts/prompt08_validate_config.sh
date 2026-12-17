#!/bin/bash

# Próba odczytania ścieżki do pliku konfiguracyjnego
if [ ! -f "$1" ]; then
    echo "File does not exist" >&2
    exit 2
fi

# Ustawienie licznika linii (1-based)
i=0

# Odczytanie każdej linii pliku
while read -r line; do
    ((i++))
    if [ -n "$line" ]; then
        # Sprawdzenie formatu linii
        if ! [[ "$line" =~ ^([^=]+)=([^=]+)$ ]]; then
            echo "Invalid line $i:" >&2
            echo "$line" >&2
            exit 4
        fi
    fi
done < "$1"

# Jeśli wszystkie linie są poprawne, wyświetlenie statusu
echo CONFIG_OK
exit 0
