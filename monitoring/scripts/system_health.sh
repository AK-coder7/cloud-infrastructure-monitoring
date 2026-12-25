
#!/bin/bash

echo "======================================"
echo "   LINUX SYSTEM HEALTH MONITOR V2"
echo "======================================"

echo ""
echo "1. SYSTEM INFORMATION"
echo "Hostname: $(hostname)"
echo "Date: $(date)"

echo ""
echo "2. CPU UTILIZATION"

read -r cpu user nice system idle iowait irq softirq steal rest < /proc/stat
idle1=$((idle + iowait))
total1=$((user + nice + system + idle + iowait + irq + softirq + steal))

sleep 1

read -r cpu user nice system idle iowait irq softirq steal rest < /proc/stat
idle2=$((idle + iowait))
total2=$((user + nice + system + idle + iowait + irq + softirq + steal))

total_diff=$((total2 - total1))
idle_diff=$((idle2 - idle1))

if [ "$total_diff" -gt 0 ]; then
    CPU_USAGE=$((100 * (total_diff - idle_diff) / total_diff))
else
    CPU_USAGE=0
fi

echo "CPU Usage: ${CPU_USAGE}%"

echo ""
echo "3. MEMORY UTILIZATION"

MEMORY_USAGE=$(free | awk '/Mem:/ {printf "%.0f", ($3/$2)*100}')
echo "Memory Usage: ${MEMORY_USAGE}%"

echo ""
echo "4. DISK UTILIZATION"

DISK_USAGE=$(df -P / | awk 'NR==2 {gsub("%","",$5); print $5}')
echo "Disk Usage: ${DISK_USAGE}%"

echo ""
echo "5. SYSTEM STATUS"

STATUS="HEALTHY"

if [ "$CPU_USAGE" -ge 80 ] || [ "$MEMORY_USAGE" -ge 80 ] || [ "$DISK_USAGE" -ge 80 ]; then
    STATUS="WARNING"
fi

echo "Overall Status: $STATUS"

echo ""
echo "======================================"
echo "   HEALTH CHECK COMPLETED"
echo "======================================"

LOG_DIR="monitoring/logs"
LOG_FILE="$LOG_DIR/system_health.log"

mkdir -p "$LOG_DIR"

{
    echo "Date: $(date)"
    echo "CPU Usage: ${CPU_USAGE}%"
    echo "Memory Usage: ${MEMORY_USAGE}%"
    echo "Disk Usage: ${DISK_USAGE}%"
    echo "Overall Status: $STATUS"
    echo "--------------------------------------"
} >> "$LOG_FILE"

echo ""
echo "Health check results saved to: $LOG_FILE"
