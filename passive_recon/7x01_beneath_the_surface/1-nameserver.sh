#!/bin/bash
nslookup -type=soa astralis-cloud.example | awk '/origin =/ {print $3}'
