#!/bin/bash

if [ $# -ne 3 ]; then
    echo "Usage: $0 input_file destination_dir output_file"
    exit 1
fi

INPUT_FILE=$1
DESTINATION=$2
REPORT_FILE=$3

total_lines=$(wc -l <"$INPUT_FILE")

while read -r line; do
    line=$(tr -s " " <"$INPUT_FILE")
    if [ -n "$line" ]; then
        src="$PWD/$line"
        if [ -f "$src" ]; then
            dest="$DESTINATION/$line"
            cp -v "$src" "$dest"
            if [ $? -eq 0 ]; then
                echo "COPIED: $line" >>"$REPORT_FILE"
            fi
        else
            echo "MISSING: $line" >>"$REPORT_FILE"
        fi
    fi
done <"$INPUT_FILE"

errors=$(grep -c 'MISSING:' "$REPORT_FILE")

echo "TOTAL=$(wc -l <"$REPORT_FILE" | awk '{print $1}') ERRORS=$errors" | tee -a "$REPORT_FILE"
