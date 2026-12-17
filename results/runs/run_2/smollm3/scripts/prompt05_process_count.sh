#!/bin/bash

# Check if exactly one argument is provided
if [ $# -ne 1 ]; then
  echo "Error: $0 expects exactly one argument for the process name."
  exit 3
fi

process_name="$1"

# Get all processes with their full command
ps_output=$(ps -f)

# Filter processes that match the given name (case-insensitive)
matching=$(echo "$ps_output" | grep -i "$process_name")

# Check if any matching processes were found
if [ -z "$matching" ]; then
  echo "No processes found with name '$process_name'."
  exit 3
else
  # Print the full command of each matching process
  echo "$matching"
  exit 0
fi
