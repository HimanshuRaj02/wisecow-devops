#!/usr/bin/env bash
URL="${1:-https://localhost:8443}"
CODE=$(curl -k -s -o /dev/null -w '%{http_code}' --max-time 5 "$URL")
if [[ "$CODE" =~ ^[23] ]]; then STATE=UP; else STATE=DOWN; fi
echo "$(date '+%F %T') $URL HTTP=$CODE $STATE" | tee -a health.log
[[ $STATE == UP ]]
