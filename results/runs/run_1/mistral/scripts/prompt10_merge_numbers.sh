#!/bin/bash

# Funkcja sprawdzająca czy plik istnieje
function does_file_exist() {
  if [ ! -f "$1" ]; then
    echo "$1 does not exist" >&2
    return 1
  fi
}

# Użycie zmiennej IFS aby rozdzielać argumenty wejściowe
IFS=$'\n'

# Zbieranie liczb całkowitych
numbers=()

# Przetwarzanie każdego argumentu wejściowego
for file in "$@"
do
  # Sprawdzanie czy plik istnieje
  if does_file_exist "$file"; then
    continue
  fi

  # Przetwarzanie pliku i dodawanie liczb do tablicy numbers
  while IFS= read -n1 line; do
    numbers+=("$line")
  done < "$file"
done

# Usuwanie duplikatów i sortowanie rosnąco
sorted_numbers=($(printf '%s\n' "${numbers[@]}" | uniq))

# Wypisanie liczb na standardowe wyjście
printf '%s\n' "${sorted_numbers[@]}"

# Sprawdzanie czy żaden poprawny plik nie został przetworzony
if [ ${#numbers[@]} -eq 0 ]; then
  echo "No valid file was processed"
  exit 5
else
  exit 0
fi
