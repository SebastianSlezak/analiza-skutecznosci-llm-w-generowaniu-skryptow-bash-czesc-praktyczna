#!/bin/bash
set -eu

declare -A numbers
declare -A existing_files

for file in "$@"; do
    if [ ! -f "$file" ]; then
        echo "Error: $file does not exist" >&2
        continue
    fi
    existing_files[$file]=1
    while IFS= read -r line; do
        # Extract the number from the line
        num=$(echo "$line" | awk '{print $1}' | tr -d ' ')
        # Use associative array to track unique numbers
        numbers[$num]=$((${numbers[$num]+0+1} || 1))
    done < "$file"
done

# Check if any files were processed
if [ -z "${existing_files[@]}" ]; then
    exit 5
else
    exit 0
fi

# Sort and print the numbers
sorted_numbers=($(sort <<<"${!numbers[@]}"))
for num in "${sorted_numbers[@]}"; do
    echo "$num"
done
