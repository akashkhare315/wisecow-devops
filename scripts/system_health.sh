#!/bin/bash
# Checks CPU, memory, disk and process count. Logs an alert if above limit.

LOG_FILE="system_health.log"

log() {
    echo "$(date '+%F %T') $1" | tee -a $LOG_FILE
}

check() {
    name=$1
    value=$2
    limit=$3
    if [ $value -gt $limit ]; then
        log "ALERT: $name is $value (limit $limit)"
    else
        log "OK: $name is $value"
    fi
}

# second sample of top gives the current CPU usage
cpu=$(top -bn2 -d1 | grep "Cpu(s)" | tail -1 | awk -F',' '{print $4}' | awk '{print int(100 - $1)}')
memory=$(free | awk '/Mem:/ {print int(($2 - $7) / $2 * 100)}')
disk=$(df -P / | awk 'NR==2 {print int($5)}')
processes=$(ps -e --no-headers | wc -l)

check "CPU %" $cpu 80
check "Memory %" $memory 80
check "Disk %" $disk 80
check "Processes" $processes 300
