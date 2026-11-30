
#!/bin/bash

# Old Log File Cleanup Script

LOG_DIR="$HOME/Davine-InternShip/Linux-DevOps-Assignment/Logs"
DAYS=7

echo "======================================"
echo "       LOG FILE CLEANUP"
echo "======================================"

# Check log directory
if [ ! -d "$LOG_DIR" ]; then
    echo "Error: Log directory does not exist!"
    exit 1
fi

echo "Log directory: $LOG_DIR"
echo "Deleting .log files older than $DAYS days..."

# Count old log files
COUNT=$(find "$LOG_DIR" -maxdepth 1 -type f -name "*.log" -mtime +$DAYS | wc -l)

echo "Old log files found: $COUNT"

# Delete old log files
find "$LOG_DIR" -maxdepth 1 -type f -name "*.log" -mtime +$DAYS -print -delete

echo ""
echo "Remaining log files:"
ls -lh "$LOG_DIR"

echo ""
echo "======================================"
echo "       CLEANUP COMPLETED"
echo "======================================"
