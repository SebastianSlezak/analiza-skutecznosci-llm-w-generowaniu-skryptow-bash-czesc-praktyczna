#!/bin/bash

# Funkcja sprawdzająca poprawność formatu linii
function check_line {
  local line=$1
  if [[ "$line" != *"="* ]] || [[ "$line" == *" ="* ]] || [[ "$line" == *" ="* ]]; then
    echo "Error: Invalid line format (line $line) on $FILE" >&2
    return 4
  fi
}

# Sprawdzenie czy plik istnieje
if [ ! -f "$1" ]; then
  echo "Error: File $1 not found" >&2
  return 2
fi

# Odczytanie pliku linia po linii
FILE="$1"
line_number=1
while IFS= read -r line; do
  # Wywołanie funkcji check_line dla każdej linii
  check_line "$line"

  # Zwiększenie licznika linii
  line_number=$((line_number + 1))
done

# Wyświetlenie wiadomości w przypadku poprawnego formatu
if [ $? -eq 0 ]; then
  echo "CONFIG_OK"
  exit 0
fi
