#!/bin/bash
for s in internal backend admin; do dig +short "$s.astralis-cloud.example" | grep -q . && { echo "$s.astralis-cloud.example"; break; }; sleep 1; done
