#!/bin/bash
# Author: Nitika Goyal
# Roll Number: 2601730131
# Purpose: Create a compressed backup of a folder

# Check whether folder argument is provided
if [ $# -eq 0 ]; then
    echo "Usage: ./backup.sh <folder>"
    exit 1
fi

SOURCE="$1"

# Check whether the folder exists
if [ ! -d "$SOURCE" ]; then
    echo "Error: Folder does not exist: $SOURCE"
    exit 1
fi

# Create backup directory
BACKUP_DIR="$HOME/DeveloperPortfolio_Backups"
mkdir -p "$BACKUP_DIR"

# Generate timestamp and backup filename
TIMESTAMP=$(date +"%Y-%m-%d_%H-%M-%S")
BACKUP_FILE="$BACKUP_DIR/backup_$TIMESTAMP.tar.gz"

# Create compressed archive
if tar -czf "$BACKUP_FILE" -C "$(dirname "$SOURCE")" "$(basename "$SOURCE")"; then
    SIZE=$(du -h "$BACKUP_FILE" | awk '{print $1}')
    MESSAGE="SUCCESS: Backup created: $BACKUP_FILE | Size: $SIZE"
    echo "$MESSAGE"
    echo "$TIMESTAMP - $MESSAGE" >> "$BACKUP_DIR/backup.log"
else
    MESSAGE="FAILED: Backup could not be created for $SOURCE"
    echo "$MESSAGE"
    echo "$TIMESTAMP - $MESSAGE" >> "$BACKUP_DIR/backup.log"
    exit 1
fi
