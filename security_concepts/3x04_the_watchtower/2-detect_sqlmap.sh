#!/bin/bash
grep 'sqlmap' "$1" | while read -r line; do
    ip=$(echo "$line" | cut -d' ' -f1)
    request=$(echo "$line" | cut -d'"' -f2)
    method=$(echo "$request" | cut -d' ' -f1)
    path=$(echo "$request" | cut -d' ' -f2- | sed 's/ HTTP.*//')
    echo "$ip,$method,$path"
done
