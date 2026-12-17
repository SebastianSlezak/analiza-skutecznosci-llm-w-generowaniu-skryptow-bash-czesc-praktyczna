#!/bin/bash

numbers=()
valid_files=0

# Iteracja przez wszystkie podane pliki
for file in "$@"; do
  if [ -f "$file" ]; then
    valid_files=1
    # Odczytanie każdej linii jako liczby i dodanie do tablicy
    while IFS= read -r line; do
      numbers+=("$line")
    done < "$file"
  else
    echo "File $file does not exist." >&2
  fi
done

# Sprawdzenie, czy były przekazane prawidłowe pliki
if [ $valid_files -eq 0 ]; then
  exit 5
fi

# Sortowanie liczb numerycznie i usunięcie duplikatów
sorted_numbers=($(printf "%s\n" "${numbers[@]}" | sort -n | uniq))

# Wypisanie wyniku
for num in "${sorted_numbers[@]}"; do
  echo "$num"
done
