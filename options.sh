#!/bin/user 

while getopts "u:vh" opt; do 
	case $opt in
       	 u)	
		 username="$OPTARG"
		 echo "User: $username"
		 ;;
         v)
		 echo "Verbose mode enabled"
	 	 ;;
	 h)
		 echo "Usage: $0 [-u username] [-v] [-h]"
		 exit 0
	 	 ;;
	 \?) 
		 echo "Invalid option: -$OPTARG" >&2 
		 exit 1
	 	;;
  	esac
done 	



------------------------------------------------------------------------------------------------------------------------------
#!/bin/bash

PS3="Choose an action (1-3): "
options=("Create Folder" "Delete Folder" "Quit")

select choice in "${options[@]}"; do
  case $choice in
    "Create Folder")
      echo "Creating folder..."
      break
      ;;
    "Delete Folder")
      echo "Deleting folder..."
      break
      ;;
    "Quit")
      break
      ;;
    *)
      echo "Invalid choice. Try again."
      ;;
  esac
done
---------------------------------------------------------------------------------------------------------------------------------------

#!/bin/bash

while [[ $# -gt 0 ]]; do
  case $1 in
    -f|--file)
      file="$2"
      shift 2 # Move past both the flag and its value
      ;;
    -h|--help)
      echo "Usage: $0 --file <filename>"
      exit 0
      ;;
    *)
      echo "Unknown option: $1"
      exit 1
      ;;
  esac
done

echo "Selected file: $file"

----------------------------------------------------------------------------------------------------------------------------------------
