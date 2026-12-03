#!/bin/bash
tail -f /var/log/auth.log | while read -r line; do
    if echo "$line" | grep "sudo" | grep -qE "COMMAND|authentication failure"; then
        echo "ALERT: Sudo violation detected!"
    fi
done
