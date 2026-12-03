#!/bin/bash
echo 'authpriv.info    /var/log/secure_remote.log' >> /etc/rsyslog.d/10-secure-remote.conf
systemctl restart rsyslog
