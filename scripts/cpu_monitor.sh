#!/bin/bash

# ==========================================================
# Project 01: Linux Server Health Monitoring
# Component: CPU Monitoring
# ==========================================================

CPU_WARNING_THRESHOLD=70
CPU_CRITICAL_THRESHOLD=90
SAMPLE_INTERVAL=2

HOSTNAME=$(hostname)
TIMESTAMP=$(date '+%Y-%m-%d %H:%M:%S')

read_cpu() {
    awk '/^cpu / {
        total = 0

        for (i = 2; i <= NF; i++) {
            total += $i
        }

        idle = $5 + $6

        print total, idle
    }' /proc/stat
}

# First CPU reading
read total1 idle1 < <(read_cpu)

sleep "$SAMPLE_INTERVAL"

# Second CPU reading
read total2 idle2 < <(read_cpu)

# Calculate counter differences
total_delta=$((total2 - total1))
idle_delta=$((idle2 - idle1))

# Validate counter difference
if [ "$total_delta" -le 0 ]; then
    echo "ERROR: Unable to calculate CPU utilization."
    exit 1
fi

# Calculate CPU usage
CPU_USAGE=$(awk -v total="$total_delta" -v idle="$idle_delta" \
    'BEGIN { printf "%.2f", ((total-idle)/total)*100 }')

# Determine health status
if awk -v usage="$CPU_USAGE" -v threshold="$CPU_CRITICAL_THRESHOLD" \
    'BEGIN { exit !(usage >= threshold) }'; then
    STATUS="CRITICAL"
elif awk -v usage="$CPU_USAGE" -v threshold="$CPU_WARNING_THRESHOLD" \
    'BEGIN { exit !(usage >= threshold) }'; then
    STATUS="WARNING"
else
    STATUS="NORMAL"
fi

# Display report
echo "=================================================="
echo "          LINUX CPU HEALTH REPORT"
echo "=================================================="
echo "Hostname       : $HOSTNAME"
echo "Date & Time    : $TIMESTAMP"
echo "CPU Usage      : ${CPU_USAGE}%"
echo "Warning Limit  : ${CPU_WARNING_THRESHOLD}%"
echo "Critical Limit : ${CPU_CRITICAL_THRESHOLD}%"
echo "Status         : $STATUS"
echo "Sample Interval: ${SAMPLE_INTERVAL} seconds"
echo "=================================================="

