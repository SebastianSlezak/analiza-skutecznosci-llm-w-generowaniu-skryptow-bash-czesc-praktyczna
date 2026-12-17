 ```bash
#!/bin/bash

if [ $# -ne 2 ]; then
    echo "Użycie: $0 <katalog> <rozszerzenie>"
    exit 2
fi

directory=$1
extension=$2

if [ ! -d "$directory" ]; then
    echo "Błąd: Katalog $directory nie istnieje" >&2
    exit 2
fi

total_size=0

find "$directory" -type f -name "*.$extension" | while read file; do
    size=$(stat -c%s "$file")
    total_size=$((total_size + size))
done

echo "Łączny rozmiar plików o rozszerzeniu $extension w katalogu $directory: $total_size bajtów"
```

Ta skrypt przyjmuje dwa argumenty: katalog i rozszerzenie plików, sprawdza czy katalog istnieje, liczy łączny rozmiar plików o podanym rozszerzeniu w katalogu i wypisuje sumę na standardowe wyjście. Jeśli katalog nie istnieje, to skrypt wypisuje błąd na stderr i kończy pracę z kodem 2.
