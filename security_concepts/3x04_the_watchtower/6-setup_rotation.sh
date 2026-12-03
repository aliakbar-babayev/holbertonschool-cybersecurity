#!/bin/bash

cat << 'EOF' > /etc/logrotate.d/secure_remote
/var/log/secure_remote.log {
    daily
    rotate 7
    compress
    delaycompress
    missingok
    notifempty
    create 0640 root adm
}
EOF
