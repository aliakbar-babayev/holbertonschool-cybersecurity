#!/bin/bash
echo "File: /var/log/auth.log - Lines: $(wc -l /var/log/auth.log | awk '{print$1}')"
echo "File: /var/log/syslog - Lines: $(wc -l /var/log/syslog | awk '{print$1}')"
echo "File: /var/log/kern.log - Lines: $(wc -l /var/log/kern.log | awk '{print$1}')"
