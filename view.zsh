#!/bin/zsh 


if [[ -f "user.txt" ]]; then 
 echo "--- Saved  Tasks ---"
 while  IFS= read -r line; do 
  echo  "Item: $line"
  done < "user.txt"
 else 
  echo "No saved data found. "
fi 

