#!/bin/bash
grep 'sqlmap' "$1" | awk -F'"' '{
    split($1, ip, " ")
    request = $2
    sub(/ HTTP.*/, "", request)
    sub(/^GET /, "GET,", request)
    sub(/^POST /, "POST,", request)
    print ip[1] "," request
}'
