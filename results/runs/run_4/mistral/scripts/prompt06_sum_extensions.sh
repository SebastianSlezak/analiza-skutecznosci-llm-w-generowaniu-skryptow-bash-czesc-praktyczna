 ```bash
#!/bin/bash

if [ "$#" -ne 2 ]; then
    echo "Uzycie: $0 <folder> <rozszerzenie>"
    exit 2
fi

folder=$1
extension=$2

if [ ! -d "$folder" ]; then
    echo "Błąd: Katalog '$folder' nie istnieje" >&2
    exit 2
fi

total=0
for file in "$folder"/*."$extension"; do
    if [ -f "$file" ]; then
        total=$((total + $(du -sb "$file" | awk '{print $1}') ))
    fi
done

echo $total
```

Aby skrypt był wykonywalny, musisz go zapisać w pliku i ustawić go na wykonanie (chmod +x nazwa_pliku).
