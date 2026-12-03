#!/bin/bash
grep 'Failed' $1 | awk '{print $(NF-3)}' | sort -r | uniq -c
