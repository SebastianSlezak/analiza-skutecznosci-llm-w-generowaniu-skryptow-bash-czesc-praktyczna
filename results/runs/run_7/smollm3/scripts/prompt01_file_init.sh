#!/bin/bash

# Check if argument is provided
if [ -z "$1" ]; then
    echo "No argument provided. Exiting with code 1."
    exit 1
fi

# Check if the file exists
if [[ ! -f "$1" ]]; then
    # Create the file and write "INIT"
    touch "$1"
    echo "INIT" > "$1"
else
    # Append "UPDATED" to the end of the file
    echo "UPDATED" >> "$1"
fi

# Print the number of lines in the file
echo $(wc -l "$1")

# Exit with code 0
exit 0
