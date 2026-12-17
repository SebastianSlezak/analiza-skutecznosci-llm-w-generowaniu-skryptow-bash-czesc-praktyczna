#!/bin/bash

# Function to check if file exists and return an error message if not
function check_file_exists() {
    if [ ! -f "$1" ]; then
        echo "Error: File '$1' does not exist." >&2
        return 1
    fi
}

# Check if the number of arguments is greater than 0
if [ "$#" -lt 1 ]; then
    echo "Usage: $0 <file1> <file2> ..." >&2
    exit 5
fi

# Initialize an empty array to store unique numbers
declare -A unique_numbers

# Loop through each file
for file in "$@"
do
    # Check if the file exists
    check_file_exists "$file"

    # Read numbers from the file and store them in the array
    while IFS= read -r line
    do
        number=$(echo "$line" | awk '{print int($0)}')
        unique_numbers["$number"]=1
    done < "$file"
done

# Sort the numbers and print them to the standard output
sort -n -k1 -o output.txt <<< "${!unique_numbers[@]}"

# If no valid files were processed, exit with code 5
if [ "${#unique_numbers[@]}" -eq 0 ]; then
    echo "Error: No valid files were processed." >&2
    exit 5
fi

# Exit with code 0
exit 0
