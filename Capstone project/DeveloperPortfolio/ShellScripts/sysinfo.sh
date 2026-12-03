#!/bin/bash
# Author: YOUR NAME (Roll No: YOUR_ROLL)
# Description: Prints a formatted system information report.

NAME="YOUR NAME"
ROLL="YOUR_ROLL"

echo "=============================================="
echo " System Report | $NAME | Roll: $ROLL | $(date)"
echo "=============================================="

echo
echo "--- CPU ---"
echo "Model : $(lscpu | awk -F: '/Model name/ {gsub(/^[ \t]+/,"",$2); print $2; exit}')"
echo "Cores : $(lscpu | awk -F: '/^CPU\(s\)/ {gsub(/^[ \t]+/,"",$2); print $2; exit}')"

echo
echo "--- Memory ---"
free -h | awk '/^Mem:/ {print "Total: " $2 "\nUsed : " $3}'

echo
echo "--- Top 3 Processes by CPU ---"
ps aux --sort=-%cpu | head -4 | awk '{printf "%-10s %-8s %-6s %s\n", $1, $2, $3, $11}'

echo
echo "Report generated successfully."
