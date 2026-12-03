#!/bin/bash
grep 'Failed password' $1 | awk '{print $(NF-3)}' | sort -r | uniq -c
