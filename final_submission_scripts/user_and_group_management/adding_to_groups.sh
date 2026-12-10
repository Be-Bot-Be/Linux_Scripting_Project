#!/bin/bash
#Name: create_users
#The purpose of this script is add users to groups
#Created: 11/28/2026
#Last Updated: 11/28/2026
#Created by: Lily K
#Last Updated by: Lily K

echo "Before continuing ensure the file being used is set up with the colums of UserID, First Name, Last Name, Temp, and Group"
echo "Name of the file uploaded: "
read fileName

awk '{ print $1 }' $fileName > text_userID.txt
awk '{ print $5 }' $fileName > text_userG.txt

readarray -t array_userID < text_userID.txt
readarray -t array_userG < text_userG.txt

i=0

for userID in "${array_userID[@]}"
do

groupName="${array_userG[i]}"

usermod -g "$groupName" "$userID"

i=$((i + 1))
done

echo "Users are added to groups"

exit 0