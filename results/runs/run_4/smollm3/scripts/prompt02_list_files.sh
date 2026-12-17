#!/bin/bash

# Check if the argument is provided
if [ -z "$1" ]; then
    echo "Please provide a directory path." >&2
    exit 2
fi

# Check if the directory exists
if [ ! -d "$1" ]; then
    echo "Directory does not exist." >&2
    exit 2
fi

# List regular files sorted
find "$1" -type f -H -l | sort
