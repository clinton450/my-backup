#!/bin/bash
# ################################
# Automated Server Backup Script
# Author: ghost_cyber
# ################################

# === CONFIGURATION ===
SOURCE_DIRS=("/etc" "/home/ghost/Documents") 
BACKUP_DIR="/home/ghost/backups"
REMOTE_USER="ghost"
REMOTE_HOST="172.20.10.3"  
REMOTE_PATH="/home/ghost/server_backups"

LOG_FILE="/home/ghost/my-backup/backup.log"
DATE=$(date +'%Y-%m-%d_%H-%M-%S')
BACKUP_FILE="backup_${DATE}.tar.gz"

# === CREATE BACKUP DIRECTORY IF NOT EXISTS ===
mkdir -p "$BACKUP_DIR"

# === START LOGGING ===
echo "[$(date)] Starting backup..." >> "$LOG_FILE"

# === CREATE TAR ARCHIVE ===
tar -czf "${BACKUP_DIR}/${BACKUP_FILE}" "${SOURCE_DIRS[@]}" 2>> "$LOG_FILE"

if [ $? -eq 0 ]; then
  echo "[$(date)] Backup created: ${BACKUP_DIR}/${BACKUP_FILE}" >> "$LOG_FILE"
else
  echo "[$(date)] ERROR: Failed to create backup" >> "$LOG_FILE"
  exit 1
fi


# === CLEAN OLD BACKUPS ===
find "$BACKUP_DIR" -type f -mtime +7 -name "*.tar.gz" -exec rm {} \;

echo "[$(date)] Cleanup done. Backup complete " >> "$LOG_FILE"
echo "Backup completed successfully!"
