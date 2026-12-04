#!/bin/bash
#Name: disk_alert
#The purpose of this script is to create a report detailing various system information, and to also alert the user if disk usage is exceeded a certain threshold
#Make sure to have both cpustat and sysstat installed on your machine before running this script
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