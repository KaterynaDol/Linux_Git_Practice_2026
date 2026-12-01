#!/bin/bash
# Create compressed backups and remove old archives.

backup_dirs=("/opt/practice" "$HOME/projects")

backup_tar="/tmp/bckup"

max_backup=3

mkdir -p "$backup_tar"

for dir in "${backup_dirs[@]}"
  do
   echo "$dir"
   backup_file="$backup_tar/$(basename $dir)_backup_$(date +%Y%m%d-%T).tar.gz"
   tar -cvzf "$backup_file" "$dir" >> "$backup_tar/list-$(date +%Y%m%d-%T).txt"
  done

find "$backup_tar" -type f -name "*.tar.gz" -mtime +$max_backup -exec rm -rf {} \;

