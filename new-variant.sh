#!/bin/bash 
 

echo "Welcome to my tuturial and team"
 
read -rp "Enter Your name: " name

echo "$name" >> user.txt
cat user.txt 
printf "\nWelcome to bash tutorial, %s\n" "$name"

while read line 
do 
echo $line
 done < user.txt 


