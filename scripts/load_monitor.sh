#!/bin/bash

# Linux Load Average Monitoring Script

HOSTNAME=$(hostname)
DATE=$(date '+%Y-%m-%d %H:%M:%S')

# Load Average
LOAD_1=$(awk '{print $1}' /proc/loadavg)
LOAD_5=$(awk '{print $2}' /proc/loadavg)
LOAD_15=$(awk '{print $3}' /proc/loadavg)

# Running and Total Processes
PROCESS_INFO=$(awk '{print $4}' /proc/loadavg)
RUNNING_PROCESSES=$(echo "$PROCESS_INFO" | cut -d'/' -f1)
TOTAL_PROCESSES=$(echo "$PROCESS_INFO" | cut -d'/' -f2)

# CPU Core Count
CPU_CORES=$(nproc)

# Threshold (based on CPU cores)
WARNING_THRESHOLD=$(awk -v cores="$CPU_CORES" 'BEGIN {printf "%.2f", cores * 0.70}')
CRITICAL_THRESHOLD=$(awk -v cores="$CPU_CORES" 'BEGIN {printf "%.2f", cores * 1.00}')

# Determine Status using 1-minute load_avg
STATUS=$(awk -v load_avg="$LOAD_1" -v warning="$WARNING_THRESHOLD" -v critical="$CRITICAL_THRESHOLD" '
BEGIN {
    if (load_avg >= critical)
        print "CRITICAL"
    else if (load_avg >= warning)
        print "WARNING"
    else
        print "NORMAL"
}')

# Display Report
echo "============================================================"
echo "             LINUX LOAD AVERAGE HEALTH REPORT"
echo "============================================================"
echo
echo "Hostname              : $HOSTNAME"
echo "Date & Time           : $DATE"
echo "CPU Cores             : $CPU_CORES"
echo
echo "Load Average (1 min)  : $LOAD_1"
echo "Load Average (5 min)  : $LOAD_5"
echo "Load Average (15 min) : $LOAD_15"
echo
echo "Running Processes     : $RUNNING_PROCESSES"
echo "Total Processes       : $TOTAL_PROCESSES"
echo
echo "Warning Threshold     : $WARNING_THRESHOLD"
echo "Critical Threshold    : $CRITICAL_THRESHOLD"
echo "Status                : $STATUS"
echo
echo "============================================================"
