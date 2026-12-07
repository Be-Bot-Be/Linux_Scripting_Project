#!/bin/bash
#Name: directory_backup
#The purpose of this script is to create backups of important directories
#Created: 11/22/2026
#Last updated:12/6/2026
#Created by: Owen M
#Last updated by: Owen M

#Variables
BACKUP="/backup"
DATE=$(date +%F)

# Create today's backup directory
mkdir -p "$BACKUP/$DATE"

# Back up only important directories
rsync -avh /home/ "$BACKUP/$DATE/home/"
rsync -avh /etc/ "$BACKUP/$DATE/etc/"
rsync -avh /var/ "$BACKUP/$DATE/var"

#Basic error handling
if rsync -avh /home/ "$BACKUP/$DATE/home/" ; then
    echo "Home directory backup successfull!"
else
    echo "Home directory backup failed!"
fi

# Delete backups older than 7 days
find "$BACKUP" -mindepth 1 -maxdepth 1 -type d -mtime +7 -exec rm -rf {} \;
echo "Backup complete: $(date)" | tee -a backup.log

# === Cron schedue: Runs every day at 2 AM====
#0 2 * * * /home/user/Storage_Management/backup_directory.sh

exit 0
