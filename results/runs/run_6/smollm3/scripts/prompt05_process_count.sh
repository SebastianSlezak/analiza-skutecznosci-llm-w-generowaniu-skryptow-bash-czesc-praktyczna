#!/bin/bash

# Check if exactly one argument is provided
if [ $# -ne 1 ]; then
    echo "Error: Please provide exactly one process name as an argument."
    exit 1
fi

process_name=$1

# Count the number of processes whose command is the given name
num_processes=$(ps -eo command | grep -i "$process_name" | wc -l)

if [ $num_processes -gt 0 ]; then
    echo "Found $num_processes processes with command: $process_name"
    exit 0
else
    echo "No processes found with command: $process_name"
    exit 3
fi
