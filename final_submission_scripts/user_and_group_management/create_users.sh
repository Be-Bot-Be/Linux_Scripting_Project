#!/bin/bash
#Name: create_users
#The purpose of this script is create user accounts from a CVS file.
#Created: 11/28/2026
#Last Updated: 11/28/2026
#Created by: Lily K
#Last Updated by: Lily K

echo "Before continuing ensure the file being used is set up with the colums of UserID, First Name, Last Name, Temp, and Group"
echo "Name of the file uploaded: "
read fileName

awk -F ',' '{ print $1 }' $fileName > text_userID.txt
awk -F ',' '{ print $2 }' $fileName > text_userF.txt
awk -F ',' '{ print $3 }' $fileName > text_userL.txt
awk -F ',' '{ print $4 }' $fileName > text_userTemp.txt

readarray -t array_userID < text_userID.txt
readarray -t array_userF < text_userF.txt
readarray -t array_userL < text_userL.txt
readarray -t array_userTemp < text_userTemp.txt

userT =$(date -d "+60 days" '+%F')
i=0

for userID in "${array_userID[@]}"
do
userFN ="${array_userF[i]} ${array_userL[i]}"

if [id "$userID" &>/dev/null]
then

#Setting up the user account
if [ "${array_userTemp[i]}" == "yes" -o "${array_userTemp[i]}" == "Yes"]
then
useradd "$userID" -c "$userFN" -e "$userT" -m
else
useradd "$userID" -c "$userFN" -m
fi

else 
echo "User $userFN is already created"
fi

i=$((i + 1))
done

echo "Users are created:"
tail -n $i /etc/passwd

exit 0