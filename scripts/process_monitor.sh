#!/bin/bash

# Linux Process Monitoring Script

HOSTNAME=$(hostname)
DATE=$(date '+%Y-%m-%d %H:%M:%S')

echo "=============================================================="
echo "                 LINUX PROCESS MONITORING REPORT"
echo "=============================================================="
echo
echo "Hostname    : $HOSTNAME"
echo "Date & Time : $DATE"
echo
echo "--------------------------------------------------------------"
echo "          TOP 5 CPU-CONSUMING PROCESSES"
echo "--------------------------------------------------------------"

ps -eo pid,ppid,user,%cpu,%mem,comm --sort=-%cpu | head -n 6

echo
echo "--------------------------------------------------------------"
echo "          TOP 5 MEMORY-CONSUMING PROCESSES"
echo "--------------------------------------------------------------"

ps -eo pid,ppid,user,%cpu,%mem,comm --sort=-%mem | head -n 6

echo
echo "=============================================================="
echo "                  MONITORING COMPLETED"
echo "=============================================================="
