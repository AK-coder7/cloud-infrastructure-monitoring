
#!/bin/bash

echo "======================================"
echo "     LINUX SYSTEM HEALTH MONITOR V2"
echo "======================================"

STATUS="HEALTHY"

# 1. SYSTEM INFORMATION
echo ""
echo "1. SYSTEM INFORMATION"
echo "Hostname: $(hostname)"
echo "Date: $(date)"
echo "Uptime: $(uptime -p)"

# 2. CPU USAGE
echo ""
echo "2. CPU USAGE"

read -r cpu user nice system idle iowait irq softirq steal guest guest_nice < /proc/stat

IDLE1=$((idle + iowait))
TOTAL1=$((user + nice + system + idle + iowait + irq + softirq + steal))

sleep 1

read -r cpu user nice system idle iowait irq softirq steal guest guest_nice < /proc/stat

IDLE2=$((idle + iowait))
TOTAL2=$((user + nice + system + idle + iowait + irq + softirq + steal))

CPU_USAGE=$(( (100 * ((TOTAL2 - TOTAL1) - (IDLE2 - IDLE1))) / (TOTAL2 - TOTAL1) ))

echo "CPU Usage: ${CPU_USAGE}%"

if [ "$CPU_USAGE" -ge 80 ]; then
    echo "WARNING: High CPU usage!"
    STATUS="WARNING"
else
    echo "CPU Status: Normal"
fi

# 3. MEMORY USAGE
echo ""
echo "3. MEMORY USAGE"

read MEM_TOTAL MEM_AVAILABLE < <(awk '/MemTotal/ {t=$2} /MemAvailable/ {a=$2} END {print t, a}' /proc/meminfo)

MEM_USAGE=$(( (100 * (MEM_TOTAL - MEM_AVAILABLE)) / MEM_TOTAL ))

echo "Memory Usage: ${MEM_USAGE}%"

if [ "$MEM_USAGE" -ge 80 ]; then
    echo "WARNING: High memory usage!"
    STATUS="WARNING"
else
    echo "Memory Status: Normal"
fi

# 4. DISK USAGE
echo ""
echo "4. DISK USAGE"

DISK_USAGE=$(df -P / | awk 'NR==2 {gsub("%","",$5); print $5}')

echo "Disk Usage: ${DISK_USAGE}%"

if [ "$DISK_USAGE" -ge 80 ]; then
    echo "WARNING: High disk usage!"
    STATUS="WARNING"
else
    echo "Disk Status: Normal"
fi

# 5. OVERALL HEALTH
echo ""
echo "======================================"
echo "          OVERALL HEALTH"
echo "======================================"

if [ "$STATUS" = "WARNING" ]; then
    echo "Status: WARNING"
else
    echo "Status: HEALTHY"
fi

echo "======================================"
echo "       HEALTH CHECK COMPLETED"
echo "======================================"
