#!/bin/bash 

read -p "Enter Your Project name :" name 

if [[ -z "$name" ]]; then 
 echo "No Project Exit... "
 exit 1 
fi
DIR="$name"

if [[ ! -d "$DIR" ]]; then 
	echo "File Created Successfully... $name " 
	mkdir -p $DIR 
	read -p  "Do you want continue anyway? (y/n): " CHOICE
	if [[ "$CHOICE" != "y"   && "CHOICE" != "Y" ]]; then 
	echo "Operation cancelled. Exiting."
	exit 1
	fi 

else 
	echo "This  $DIR already exit... !!! "
	fi
echo "Continuing with the rest of the scripting..."




