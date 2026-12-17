#!/bin/bash

# Function to check if a process exists
function process_exists() {
  ps aux | grep -q "$1" && echo "Process found"
  return $?
}

# Check if the script receives one argument
if [ "$#" -ne 1 ]; then
  echo "Usage: $0 <process_name>"
  exit 3
fi

# Check if the provided process name exists
if ! process_exists "$1"; then
  echo "Process not found"
  exit 3
fi

# Get the count of the process
process_count=$(ps aux | grep "$1" | wc -l)
echo "Number of running processes: $process_count"

# Exit with status code 0 if the process count is greater than 0
if [ "$process_count" -gt 0 ]; then
  exit 0
else
  echo "No running processes found"
  exit 3
fi
