#!/bin/bash 

read -rp "What is you looking: " name 

if [[ -z "$name" ]]; then 
 echo "Enter your search key.... "
exit 1
fi 
 if  grep -qiw  "$name" user.txt; then 
     echo "$name found: "
   grep -inw "$name" user.txt 
   else 
   echo "$name not found:"
fi 

