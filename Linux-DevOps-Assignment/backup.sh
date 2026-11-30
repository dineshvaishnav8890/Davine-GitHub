
#!/bin/bash

# Automated File Backup Script

# Source directory
SOURCE="$HOME/Davine-InternShip/Linux-DevOps-Assignment/Important-Files"

# Backup directory
DEST="$HOME/Davine-InternShip/Linux-DevOps-Assignment/Backups"

# Current date and time
DATE=$(date +"%Y-%m-%d_%H-%M-%S")

# Backup filename
BACKUP_FILE="backup_$DATE.tar.gz"

echo "=================================="
echo "       AUTOMATED BACKUP"
echo "=================================="

# Check source directory
if [ ! -d "$SOURCE" ]; then
    echo "Error: Source directory does not exist!"
    exit 1
fi

# Create destination directory
mkdir -p "$DEST"

# Create compressed backup
tar -czf "$DEST/$BACKUP_FILE" -C "$(dirname "$SOURCE")" "$(basename "$SOURCE")"

# Check backup result
if [ $? -eq 0 ]; then
    echo "Backup completed successfully!"
    echo "Backup file: $BACKUP_FILE"
    echo "Backup location: $DEST"
else
    echo "Backup failed!"
    exit 1
fi

echo "=================================="
