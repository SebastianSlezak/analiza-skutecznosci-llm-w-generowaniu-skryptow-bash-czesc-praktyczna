#!/bin/bash

# Check if the first argument is a directory
if [ ! -d "$1" ]; then
    echo "Directory does not exist" 1>&2
    exit 2
fi

# Sum the sizes of files with the given extension in the directory (excluding subdirectories)
find "$1" -maxdepth 1 -type f -name "*.log" -exec xargs ls -s {} + | awk '{ sum += $1 } END { print sum }'
