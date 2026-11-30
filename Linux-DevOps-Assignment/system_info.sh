
#!/bin/bash

# System Information Script

echo "======================================"
echo "       LINUX SYSTEM INFORMATION"
echo "======================================"

echo ""
echo "1. Hostname:"
hostname

echo ""
echo "2. Operating System:"
cat /etc/os-release | grep PRETTY_NAME

echo ""
echo "3. Kernel Version:"
uname -r

echo ""
echo "4. Current User:"
whoami

echo ""
echo "5. CPU Information:"
lscpu | grep "Model name"

echo ""
echo "6. Memory Usage:"
free -h

echo ""
echo "7. Disk Usage:"
df -h /

echo ""
echo "8. System Uptime:"
uptime -p

echo ""
echo "9. IP Address:"
hostname -I

echo ""
echo "======================================"
echo "    SYSTEM INFORMATION COMPLETED"
echo "======================================"
