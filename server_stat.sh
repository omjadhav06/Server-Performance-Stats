#!/bin/bash


echo "=========================================="
echo "      SERVER PERFORMANCE STATISTICS       "
echo "=========================================="

echo "OS Version: $(cat /etc/os-release | grep "PRETTY_NAME" | cut -d '"' -f 2)"
echo "Uptime: $(uptime -p)"
echo "Load Average: $(uptime | awk -F'load average:' '{ print $2 }')"
echo "------------------------------------------"


# Calculates usage by looking at idle time (100 - idle)
cpu_usage=$(top -bn1 | grep "Cpu(s)" | sed "s/.*, *\([0-9.]*\)%* id.*/\1/" | awk '{print 100 - $1"%"}')
echo "Total CPU Usage: $cpu_usage"

echo "Memory Usage:"
free -m | awk 'NR==2{printf "   Used: %sMB / Total: %sMB (%.2f%%)\n", $3, $2, $3*100/$2 }'
free -m | awk 'NR==2{printf "   Free: %sMB\n", $4}'

echo "Disk Usage:"
df -h --total | grep 'total' | awk '{printf "   Used: %s / Total: %s (%s)\n", $3, $2, $5}'


echo "------------------------------------------"
echo "Top 5 Processes by CPU Usage:"
ps -eo pid,ppid,cmd,%cpu --sort=-%cpu | head -n 6

echo "------------------------------------------"
echo "Top 5 Processes by Memory Usage:"
ps -eo pid,ppid,cmd,%mem --sort=-%mem | head -n 6
