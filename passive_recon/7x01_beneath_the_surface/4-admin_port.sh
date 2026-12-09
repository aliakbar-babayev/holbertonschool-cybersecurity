#!/bin/bash
nmap admin.astralis-cloud.example -p 49152-65535 --open -oG - | awk -F'[/ ]+' '/Ports:/{for(i=1;i<=NF;i++) if($i=="open") print $(i-1)}'
