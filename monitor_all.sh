#!/bin/bash

# Logging Configuration
PROJECT_DIR="$(cd "$(dirname "$0")" && pwd)"
SCRIPT_DIR="$PROJECT_DIR/scripts"
LOG_DIR="$PROJECT_DIR/logs"

mkdir -p "$LOG_DIR"

LOG_FILE="$LOG_DIR/health_report_$(date '+%Y-%m-%d_%H-%M-%S').log"

exec > >(tee -a "$LOG_FILE") 2>&1

# Linux Server Health Monitoring - Master Script

PROJECT_DIR="$(cd "$(dirname "$0")" && pwd)"
SCRIPT_DIR="$PROJECT_DIR/scripts"

echo "=================================================="
echo "       LINUX SERVER HEALTH MONITORING"
echo "=================================================="
echo

echo "Starting CPU Monitoring..."
"$SCRIPT_DIR/cpu_monitor.sh"
echo

echo "Starting Memory Monitoring..."
"$SCRIPT_DIR/memory_monitor.sh"
echo

echo "Starting Disk Monitoring..."
"$SCRIPT_DIR/disk_monitor.sh"
echo

echo "Starting Process Monitoring..."
"$SCRIPT_DIR/process_monitor.sh"
echo

echo "Starting Load Average Monitoring..."
"$SCRIPT_DIR/load_monitor.sh"
echo

echo "=================================================="
echo "       ALL MONITORING COMPLETED"
echo "=================================================="
