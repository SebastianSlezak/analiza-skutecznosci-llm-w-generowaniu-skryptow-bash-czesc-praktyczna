#!/bin/bash

# Check if exactly two arguments are provided
if [ $# -ne 2 ]; then
    echo "Usage: $0 <file> <level>" 1>&2
    exit 1
fi

# Extract the file path and level from the arguments
file_path="$1"
level="$2"

# Check if the file exists and is a regular file
if [ ! -f "$file_path" ]; then
    echo "File not found" 1>&2
    exit 2
fi

# Use grep to find all lines that start with [LEVEL]
grep -E "^$$level$$" "$file_path"
