#!/bin/bash

dir="$1"

if [ ! -d "$dir" ]; then
    echo "Error: Directory does not exist." >&2
    exit 2
fi

find "$dir" -maxdepth 1 -type f -not -name '.*' -print | sort
