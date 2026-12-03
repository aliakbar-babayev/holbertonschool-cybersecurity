#!/bin/bash
grep -E '" (404|403|4[0-9][0-9]) ' "$1" | awk '{print $1}' | sort | uniq -c | awk '$1 > 5 {print "ALERT: IP " $2 " is scanning us!"}'
