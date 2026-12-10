#!/bin/bash
#Name: directory_backup
#The purpose of this script is to create backups of important directories
#Created: 11/22/2026
#Last updated:12/10/2026
#Created by: Owen M
#Last updated by: Owen M

#Variables
BACKUP="/backup"
DATE=$(date +%F)

# Create today's backup directory
mkdir -p "$BACKUP/$DATE"

# Back up only important directories
rsync -ah /home/ "$BACKUP/$DATE/home/"
rsync -ah /etc/ "$BACKUP/$DATE/etc/"
rsync -ah /var/ "$BACKUP/$DATE/"

#Basic error handling
if rsync -ah /home/ "$BACKUP/$DATE/home/" ; then
    echo "/home directory backup successfull!"
else
    echo "/home directory backup failed!"
fi

if rsync -ah /etc/ "$BACKUP/$DATE/etc/" ; then
    echo "/etc directory backup successfull!"
else
    echo "/etc directory backup failed!"
fi

if rsync -ah /var/ "$BACKUP/$DATE/var" ; then
    echo "/var directory backup successfull!"
else
    echo "/var directory backup failed!"
fi

# Delete backups older than 7 days
find "$BACKUP" -mindepth 1 -maxdepth 1 -type d -mtime +7 -exec rm -rf {} \;
echo "Backup complete: $(date)" | tee -a backup.log

# ===Run every day at 2 AM====
#anacron: 1 5 backup_directory /home/backup_directory
#anacron: 1 5 backup_directory /home/backup_directory
exit 0
