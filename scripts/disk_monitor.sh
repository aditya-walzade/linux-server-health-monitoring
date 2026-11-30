#!/bin/bash

# Disk Usage Thresholds
DISK_WARNING_THRESHOLD=70
DISK_CRITICAL_THRESHOLD=90

# System Information
HOSTNAME=$(hostname)
DATE=$(date '+%Y-%m-%d %H:%M:%S')

# Disk Usage of Root Filesystem
DISK_USAGE=$(df -P / | awk 'NR==2 {gsub("%","",$5); print $5}')
DISK_TOTAL=$(df -hP / | awk 'NR==2 {print $2}')
DISK_USED=$(df -hP / | awk 'NR==2 {print $3}')
DISK_AVAILABLE=$(df -hP / | awk 'NR==2 {print $4}')

# Determine Status
if [ "$DISK_USAGE" -ge "$DISK_CRITICAL_THRESHOLD" ]; then
    STATUS="CRITICAL"
elif [ "$DISK_USAGE" -ge "$DISK_WARNING_THRESHOLD" ]; then
    STATUS="WARNING"
else
    STATUS="NORMAL"
fi

# Display Report
echo "======================================================"
echo "             LINUX DISK HEALTH REPORT"
echo "======================================================"
echo
echo "Hostname          : $HOSTNAME"
echo "Date & Time       : $DATE"
echo "Filesystem         : /"
echo "Total Disk        : $DISK_TOTAL"
echo "Used Disk         : $DISK_USED"
echo "Available Disk    : $DISK_AVAILABLE"
echo "Disk Usage        : ${DISK_USAGE}%"
echo "Warning Limit     : ${DISK_WARNING_THRESHOLD}%"
echo "Critical Limit    : ${DISK_CRITICAL_THRESHOLD}%"
echo "Status            : $STATUS"
echo
echo "======================================================"
