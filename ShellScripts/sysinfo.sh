#!/usr/bin/env bash
# Author: Nandini (Roll No: 2601060101)

NAME="Nandini"
ROLL="2601060101"
CURRENT_DATE=$(date)

CPU_MODEL=$(lscpu | awk -F: '/Model name/ {gsub(/^[ \t]+/, "", $2); print $2; exit}')
CPU_CORES=$(lscpu | awk -F: '/^CPU\(s\):/ {gsub(/^[ \t]+/, "", $2); print $2; exit}')
MEM_STATS=$(free -h | awk '/^Mem:/ {print "Total: " $2 " | Used: " $3}')
TOP_PROCS=$(ps -eo pid,comm,%cpu --sort=-%cpu | head -n 4)

echo "=================================================="
echo "Name: $NAME | Roll No: $ROLL | Date: $CURRENT_DATE"
echo "=================================================="
echo "CPU Model: ${CPU_MODEL:-N/A}"
echo "CPU Cores: ${CPU_CORES:-N/A}"
echo "Memory: $MEM_STATS"
echo ""
echo "Top 3 Processes by CPU Usage:"
echo "$TOP_PROCS"
echo "=================================================="
echo "Report generated successfully."
