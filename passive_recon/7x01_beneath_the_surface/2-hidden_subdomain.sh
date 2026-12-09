#!/bin/bash
gobuster -m dns -u astralis-cloud.example -w /usr/share/wordlists/astralis-subdomains.txt -t 1 -q | grep -E 'internal|backend|admin' | awk '{print $2}' | head -n1
