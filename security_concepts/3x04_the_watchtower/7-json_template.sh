#!/bin/bash
echo '$template json_fmt,"{\"time\":\"%timestamp%\", \"host\":\"%hostname%\", \"msg\":\"%msg%\"}\n"' >> /etc/rsyslog.conf
