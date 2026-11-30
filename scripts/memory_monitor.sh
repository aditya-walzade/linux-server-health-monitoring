#!/bin/bash

# ==========================================
# Linux Server Memory Health Monitoring
# ==========================================

MEM_WARNING_THRESHOLD=70
MEM_CRITICAL_THRESHOLD=90

# Read memory values from /proc/meminfo
MEM_TOTAL=$(awk '/MemTotal:/ {print $2}' /proc/meminfo)
MEM_AVAILABLE=$(awk '/MemAvailable:/ {print $2}' /proc/meminfo)

# Calculate used memory
MEM_USED=$((MEM_TOTAL - MEM_AVAILABLE))

# Convert values from KB to MB
TOTAL_MB=$((MEM_TOTAL / 1024))
USED_MB=$((MEM_USED / 1024))
AVAILABLE_MB=$((MEM_AVAILABLE / 1024))

# Calculate memory usage percentage
MEM_USAGE=$(awk -v used="$MEM_USED" -v total="$MEM_TOTAL" \
'BEGIN {printf "%.2f", (used/total)*100}')

# Determine health status
if awk -v usage="$MEM_USAGE" -v threshold="$MEM_CRITICAL_THRESHOLD" \
'BEGIN {exit !(usage >= threshold)}'; then
    STATUS="CRITICAL"

elif awk -v usage="$MEM_USAGE" -v threshold="$MEM_WARNING_THRESHOLD" \
'BEGIN {exit !(usage >= threshold)}'; then
    STATUS="WARNING"

else
    STATUS="NORMAL"
fi

# Display report
echo "======================================================"
echo "             LINUX MEMORY HEALTH REPORT"
echo "======================================================"
echo "Hostname          : $(hostname)"
echo "Date & Time       : $(date '+%Y-%m-%d %H:%M:%S')"
echo "Total Memory      : ${TOTAL_MB} MB"
echo "Used Memory       : ${USED_MB} MB"
echo "Available Memory  : ${AVAILABLE_MB} MB"
echo "Memory Usage      : ${MEM_USAGE}%"
echo "Warning Limit     : ${MEM_WARNING_THRESHOLD}%"
echo "Critical Limit    : ${MEM_CRITICAL_THRESHOLD}%"
echo "Status            : ${STATUS}"
echo "======================================================"
