#!/bin/bash

# Check if the argument is provided
if [ -z "$1" ]; then
    echo "Missing required argument: directory path" >&2
    exit 2
fi

# Check if the provided path is a directory
if [ ! -d "$1" ]; then
    echo "Directory '$1' does not exist." >&2
    exit 2
fi

# List regular files that are not hidden, sorted alphabetically
find "$1" -type f -not -name ".*" | sort
