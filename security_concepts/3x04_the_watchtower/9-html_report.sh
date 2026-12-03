#!/bin/bash
echo "<!DOCTYPE html>" > "$2"
echo "<html><head><title>Security Report</title></head><body>" >> "$2"
echo "<h1>Security Report</h1>" >> "$2"
echo "<table>" >> "$2"
echo "<tr><th>Attempts</th><th>IP</th></tr>" >> "$2"
grep 'Failed password' "$1" | grep -oE 'from [0-9]+\.[0-9]+\.[0-9]+\.[0-9]+' | awk '{print $2}' | sort | uniq -c | sort -rn | head -5 | awk '{print "<tr><td>" $1 "</td><td>" $2 "</td></tr>"}' >> "$2"
echo "</table>" >> "$2"
echo "</body></html>" >> "$2"
