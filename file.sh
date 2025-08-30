#!/bin/bash


THRESHOLD=80


EMAIL="youremail@email.com"
USAGE=$(df -h / | awk 'NR==2 {print $5}' | sed 's/%//')

if [ "$USAGE" -ge "$THRESHOLD" ]; then
    MESSAGE="Warning: Disk usage on / has reached ${USAGE}% (Threshold: ${THRESHOLD}%)"
    echo "$MESSAGE"

   
    if command -v notify-send >/dev/null 2>&1; then
        notify-send "Disk Alert" "$MESSAGE"
    fi

    if command -v mail >/dev/null 2>&1; then
        echo "$MESSAGE" | mail -s "Disk Usage Alert" "$EMAIL"
    fi
else
    echo "Disk usage is under control: ${USAGE}%"
fi

