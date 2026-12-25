
#!/bin/bash

echo "=================================="
echo "   LINUX SYSTEM HEALTH MONITOR"
echo "=================================="

echo ""
echo "1. SYSTEM INFORMATION"
hostname
date

echo ""
echo "2. CPU INFORMATION"
lscpu | grep "Model name"
nproc

echo ""
echo "3. MEMORY USAGE"
free -h

echo ""
echo "4. DISK USAGE"
df -h /

echo ""
echo "5. SYSTEM UPTIME"
uptime

echo ""
echo "=================================="
echo "   HEALTH CHECK COMPLETED"
echo "=================================="
