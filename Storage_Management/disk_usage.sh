#!/bin/bash
#Name: disk_alert
#the purpose of this script is to check the available disk space on the machine and alert the user if it exceeds a certain amount
#Created: 12/2/2026
#Last updated:12/3/2026
#Created by: Owen M
#Last updated by: Owen M

#Variables
USAGE=$(df -h / | awk 'NR==2 {print $5}')
THRESHOLD=80

#Records date and time into the report
date "+%F +%T" >> disk_alert.log

#Checks disk usage
if [ "${USAGE%?}" -gt "$THRESHOLD" ]; then
    echo "Disk usage is above threshold: $USAGE" | tee -a disk_alert.log 

else
    echo "Disk usage is within limits: $USAGE" | tee -a disk_alert.log 
fi

#CPU Statistics
echo "CPU Statistics: "
cpustat 1 1 | tee -a disk_alert.log

#I/O Statistics
echo "I/O Statistics: "
iostat | tee -a disk_alert.log

echo "Data recorded to disk_alert.log"

exit 0