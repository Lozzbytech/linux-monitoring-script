#!/bin/bash

CPU=$(top -bn1 | grep "Cpu(s)" | awk '{print 100 - $8}')
MEM=$(free | awk '/Mem:/ {printf "%.0f", $3/$2 * 100}')
DISK=$(df / | awk 'NR==2 {print $5}' | tr -d '%')

echo "===== SYSTEM HEALTH ====="
echo "CPU Usage: $CPU%"
echo "Memory Usage: $MEM%"
echo "Disk Usage: $DISK%"

# Threshold checks
[ "${CPU%.*}" -gt 80 ] && echo "ALERT: High CPU Usage!"
[ "$MEM" -gt 80 ] && echo "ALERT: High Memory Usage!"
[ "$DISK" -gt 80 ] && echo "ALERT: High Disk Usage!"

echo "========================="
echo "Running Processes:"
ps -eo pid,comm,%cpu,%mem --sort=-%cpu | head -6