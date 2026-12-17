#!/bin/bash

# Check if the argument count is correct
if [ $# -ne 1 ]; then
  echo "Użycie: $0 <Nazwa procesu>"
  exit 1
fi

# Filter processes by the given command name
count=$(ps -C "$1" | wc -l)

# Output the count and exit with the appropriate code
if [ $count -gt 0 ]; then
  echo $count
  exit 0
else
  echo 0
  exit 3
fi
