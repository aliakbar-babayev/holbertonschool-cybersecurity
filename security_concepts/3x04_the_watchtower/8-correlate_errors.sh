#!/bin/bash
awk '$9 ~ /^4/ {print $1}' "$1" | sort | uniq -c | awk '$1 > 5 {print "ALERT: IP " $2 " is scanning us!"}'
