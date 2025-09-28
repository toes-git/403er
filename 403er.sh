#!/bin/bash

# Input: file containing list of URLs, one per line
# Usage: ./403er.sh urls.txt

INPUT_FILE="$1"
OUTPUT_FILE="403_urls.txt"

# Clear the output file if it exists
> "$OUTPUT_FILE"

while IFS= read -r url; do
    # Skip empty lines
    [[ -z "$url" ]] && continue
    
    # Get only the HTTP status code
    status=$(curl -o /dev/null -s -w "%{http_code}" "$url")

    if [[ "$status" == "403" ]]; then
        echo "$url" | tee -a "$OUTPUT_FILE"
    fi
done < "$INPUT_FILE"

echo "Done. 403 URLs saved in $OUTPUT_FILE"
