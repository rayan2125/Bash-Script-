file=user-1.txt
if [[ -f "$file" ]] ; then 
 echo "File exits . "
 else 
	touch file 	
   echo "file created $file"
fi 


 
