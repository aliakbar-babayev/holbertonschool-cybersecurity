#!/bin/bash
echo "<!DOCTYPE html>" > $2
echo "<html><head><title>Security Report</title></head><body>" | tee -a $2
echo "<h1>Security Report</h1>" | tee -a $2
echo "<table>" | tee -a $2
echo "<tr><th>Attempts</th><th>IP</th></tr>" | tee -a $2
grep 'Failed password' "$1" | grep -oE 'from [0-9]+\.[0-9]+\.[0-9]+\.[0-9]+' | awk '{print $2}' | sort | uniq -c | sort -rn | head -5 | awk '{print "<tr><td>" $1 "</td><td>" $2 "</td></tr>"}' | tee -a $2
echo "</table>" | tee -a $2
echo "</body></html>" | tee -a $2
