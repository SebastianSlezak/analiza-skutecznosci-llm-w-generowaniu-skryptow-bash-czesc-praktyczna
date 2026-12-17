#!/bin/bash

# Check if the correct number of arguments is provided
if [ "$#" -ne 1 ]; then
    echo "Error: Please provide a single directory path." >&2
    exit 2
fi

directory="$1"

# Check if the directory exists
if [ ! -d "$directory" ]; then
    echo "Error: Directory '$directory' does not exist." >&2
    exit 2
fi

# List regular files not starting with a dot, sorted
find "$directory" -type f -name '[^.]*' | sort
