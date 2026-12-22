#!/bin/bash 

echo "We are removing file or its folder"
current_dir=$(pwd)
echo "List of Directory is:"
ls $current_dir
#echo "My Current path is right now $current_dir"
#echo "Keep Learing..."

PS3="Enter the number of the file or directory: "

select item in *; do 
  if [ -n "$item" ]; then 
	echo "You selected: $item"
	rm -rf $item
	break
  else 
	echo "Invalid selection. Please try agian"
  fi 
done 

	




