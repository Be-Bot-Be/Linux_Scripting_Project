#!/bin/bash
#Name: connect_to_repository
#The purpose of this script is to connect a Linux Machine to the repository.
#Created: 10/30/2026
#Last Updated: 11/28/2026
#Created by: Lily K
#Last Updated by: Lily K

#Variables
hostname= hostname

echo "Now running connected_to_repository Script for Machine $hostname"


git remote add origin https://github.com/Be-Bot-Be/Linux_Scripting_Project.git

#GitHub Sign-In
echo "sign in..."
echo "Name:"
read $name
echo "email:"
read $email

git config --global user.name $name
git config --global user.email $email

sudo apt install gh -y

gh auth login



exit 0