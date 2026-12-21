#!/bin/bash 


read -rp "Enter Your Name : " name ;

#if [[ -z "$name" ]]; then  echo "Erorr : Cannot be empty... "fi

result= $(grep "$name" user.txt)

if [[ -z "$result" ]]; then 
	echo " No Match Found"
else 	
fi 
 








