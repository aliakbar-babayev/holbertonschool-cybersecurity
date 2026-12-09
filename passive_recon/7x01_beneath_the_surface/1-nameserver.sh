#!/bin/bash
nslookup -type=ns astralis-cloud.example | awk '/origin =/ {print $3}'
