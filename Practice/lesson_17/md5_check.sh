#!/bin/bash

# Calculate MD5 checksums for files in a directory.

read -p "Enter the directory path to check: " pathcheck

if [ ! -d $pathcheck ]
then
    echo "Error: Directory not found!"
    exit 1
fi

read -p "Enter the path for the result file: " pathresult

mkdir -p $pathresult

name_file=$pathresult/$(basename $pathcheck)-"md5-sum.txt"

echo "Result file: $name_file"

for file in "$pathcheck"/*
do
    if [ -f $file ]
    then
        echo "File name: $file"
        md5sum "$file" >> "$name_file"
    fi
done

echo "Done"
