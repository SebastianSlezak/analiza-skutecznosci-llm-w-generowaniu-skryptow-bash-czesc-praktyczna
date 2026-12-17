

# prompt04_filter_logs.sh

# Kompilacja: chmod +x prompt04_filter_logs.sh
# Uruchomienie: ./prompt04_filter_logs.sh <sciezka_do_pliku_logu> <poziom_logowania>

#!/bin/bash

# Sprawdzenie, czy został podany dokładnie 2 argument
if [ $# -ne 2 ]; then
    echo "Error: Not enough arguments." >&2
    exit 1
fi

# Przygotowanie poziomu logowania do porównania
log_level="$2"
log_level_lower=$(echo "$log_level" | tr '[:upper:]' '[:lower:]')

# Sprawdzenie, czy plik logu istnieje
if [ ! -f "$1" ]; then
    echo "Error: File not found." >&2
    exit 2
fi

# Przegladanie każdej linii w pliku logu
while read -r line; do
    # Sprawdzenie, czy linia rozpiera się od poziomu logowania
    if [ "${line:0:${#log_level_lower}}" = "$log_level_lower" ]; then
        echo "$line"
    fi
done < "$1"
