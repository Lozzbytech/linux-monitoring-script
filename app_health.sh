#!/bin/bash

URL="https://google.com"

STATUS=$(curl -L -s -o /dev/null -w "%{http_code}" --max-time 10 "$URL")

echo "Checking Application: $URL"

if [[ "$STATUS" =~ ^2[0-9][0-9]$ ]]; then
    echo "STATUS: UP"
    echo "HTTP Code: $STATUS"
else
    echo "STATUS: DOWN"
    echo "HTTP Code: ${STATUS:-No Response}"
fi