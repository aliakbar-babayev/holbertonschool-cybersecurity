#!/bin/bash
nslookup -type=ns astralis-cloud.example | awk '/nameserver =/ {sub(/\.$/, "", $4); print $4}'
