# #!/bin/bash 

# read -p "Do you want Create Directory or Sub-Directory ? (y/n): " CHOICE
# 	if [[ "$CHOICE" != "y" &&  "$CHOICE" != "Y" ]]; then 
# 		read -p "Enter your Directory name :" name 
# 			if [[ -z "$name" ]]; then 
# 				read -p "Do you want continue or not? (y/n): " F_CHOICE 
# 					if [[ "$F_CHOICE" != "y" &&  "$F_CHOICE" != "Y" ]]; then 
# 						echo "Exit..."
# 						exit 1 
# 					fi
# 				echo "Continue ... "
# 				read -p "So , Enter Your Directory name :" name 
# 				DIR ="$name"
# 				if [[ ! -d "$DIR" ]]; then 
# 				         echo "$DIR is Created...!"
# 					 mkdir -p "$DIR"
# 				 else 
# 					echo "This $DIR already exit ...!"
# 					read -p "Do you Create another Directory? (y/n): " N_CHOICE 
# 						if [[ "$N_CHOICE" != "y" && "$N_CHOICE" != "Y" ]]; then 
# 							echo "Exit..."
# 						else 
# 							mkdir -p "$DIR"
# 							echo "$DIR is Created...!"
# 						fi
  		
# 				fi 
# 			else 
# 			  echo "Somethink have problems..."
# 			fi
# 	  else 
# 		echo "Sub-dir is loading right now...!"
	
# 	fi 
 


 #!/bin/bash

read -p "Do you want to create a directory? (y/n): " CHOICE
if [[ "$CHOICE" == "y" || "$CHOICE" == "Y" ]]; then
    read -p "Enter your directory name: " name

    # Keep asking while the name is empty
    while [[ -z "$name" ]]; do
        read -p "Name is empty. Do you want to continue? (y/n): " F_CHOICE
        if [[ "$F_CHOICE" != "y" && "$F_CHOICE" != "Y" ]]; then
            echo "Exit..."
            exit 0
        fi
        read -p "Enter your directory name: " name
    done

    DIR="$name"
    if [[ ! -d "$DIR" ]]; then
        mkdir -p "$DIR" && echo "$DIR is created...!"
    else
        echo "$DIR already exists...!"
        read -p "Do you want to create another directory? (y/n): " N_CHOICE
        if [[ "$N_CHOICE" == "y" || "$N_CHOICE" == "Y" ]]; then
            read -p "Enter the new directory name: " DIR
            mkdir -p "$DIR" && echo "$DIR is created...!"
        else
            echo "Exit..."
        fi
    fi
else
    echo "Sub-dir is loading right now...!"
fi
