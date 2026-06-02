#!/bin/bash

LOG_DIR="/var/log/monitoring"
LOG_FILE="$LOG_DIR/system_monitor.log"

sudo mkdir -p $LOG_DIR

TIMESTAMP=$(date "+%Y-%m-%d %H:%M:%S")

DISK_USAGE=$(df -h / | awk 'NR==2 {print $5}')
MEMORY_USAGE=$(free | awk 'NR==2 {print $3/$2 * 100}')
CPU_USAGE=$(top -bn1 | grep "Cpu(s)" | awk '{print $2}')

echo "$TIMESTAMP | Disk: $DISK_USAGE | Memory: $MEMORY_USAGE% | CPU: $CPU_USAGE%" | sudo tee -a $LOG_FILE

if [[ ${DISK_USAGE%?} -gt 80 ]]; then
    echo "$TIMESTAMP ALERT: Disk usage high: $DISK_USAGE" | sudo tee -a $LOG_FILE
fi