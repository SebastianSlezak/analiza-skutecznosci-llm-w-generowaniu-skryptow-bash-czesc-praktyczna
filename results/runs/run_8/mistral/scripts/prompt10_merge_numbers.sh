#!/bin/bash

# Function to check if file exists
function file_exists() {
    if [ -f "$1" ]; then
        return 0
    else
        return 1
    fi
}

# Main program logic
if [ "$#" -eq 0 ]; then
    echo "Brak przekazanych plików." >&2
    exit 5
fi

declare -a files_array

# Store file paths in an array and check if they exist
for file in "$@"
do
    if file_exists "$file"; then
        files_array+=("$file")
    else
        echo "Plik $file nie istnieje." >&2
    fi
done

# If there are no valid files, exit with code 5
if [ "${#files_array[@]}" -eq 0 ]; then
    exit 5
fi

# Merge and sort numbers from all valid files
declare -i merged_array=()

for file in "${files_array[@]}"
do
    for line in $(cat "$file")
    do
        merged_array+=("$line")
    done
done

# Remove duplicates and sort the array
uniqued_array=($(sort -u -n -t+1 <<<"${merged_array[@]}"))

# Print the result
echo "${uniqued_array[@]}"

exit 0
