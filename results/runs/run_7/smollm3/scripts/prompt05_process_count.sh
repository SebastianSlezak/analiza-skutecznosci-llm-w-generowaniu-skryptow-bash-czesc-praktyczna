#!/bin/bash

# Function to count processes containing the specified name in their command
count_processes_with_name() {
    local process_name="$1"
    local count=0

    # Get all processes with ps -f
    ps -f | awk '$3 ~ /'"$process_name"'/ { count++ }

    echo "$count"
}

# Check if the process name is provided
if [ $# -ne 1 ]; then
    echo "Error: Please provide exactly one process name." >&2
    exit 1
fi

# Get the process name from the first argument
process_name="$1"

# Count the number of processes containing the name in their command
count="$(count_processes_with_name "$process_name")"

# Output the count
echo "$count"

# Exit code based on the count
exit $((count > 0 ? 0 : 3))
