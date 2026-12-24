#!/usr/bin/env bash
FILE="${1:?Usage: $0 access.log}"
[[ -r "$FILE" ]] || { echo "Cannot read $FILE"; exit 1; }
echo "Total requests: $(wc -l < "$FILE")"
echo "404 errors: $(awk '$9==404{n++} END{print n+0}' "$FILE")"
echo "Top 5 pages:"
awk '{print $7}' "$FILE" | sort | uniq -c | sort -rn | head -5
echo "Top 5 IP addresses:"
awk '{print $1}' "$FILE" | sort | uniq -c | sort -rn | head -5
