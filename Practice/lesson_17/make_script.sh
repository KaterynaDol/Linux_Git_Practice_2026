#!/bin/bash

# Create an executable Bash script and open it in Nano.

read -p "Enter the directory path: " script_path
read -p "Enter the script name: " name

mkdir -p "$script_path"
ls $script_path/$name 2>/dev/null

if [ "$?" -eq 0 ]
then
    echo "Error: File $script_path/$name already exists."
    exit 1
else
    echo "Creating script at: $script_path/$name"
    echo "#!/bin/bash" > $script_path/$name
    echo "#" >> $script_path/$name
    echo "# Write your code here" >> $script_path/$name
    chmod +x $script_path/$name
    nano -l $script_path/$name
fi
