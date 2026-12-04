#!/bin/bash
#Name: disk_alert
#the purpose of this script is to check the available disk space on the machine and alert the user if it exceeds a certain amount
#Created: 12/2/2026
#Last updated:12/3/2026
#Created by: Owen M
#Last updated by: Owen M
#variables

USAGE=$(df -h / | awk 'NR==2 {print $5}')
THRESHOLD=80

date %F >> disk_alert
if [ "${USAGE%?}" -gt "$THRESHOLD" ]; then
    echo "Disk usage is above threshold: $USAGE" | tee -a disk_alert.log 

else
    echo "Disk usage is within limits: $USAGE" | tee -a disk_alert.log 
fi
#awk 'NR==2 {print $5}' should theoretically look at the use% column



exit 0