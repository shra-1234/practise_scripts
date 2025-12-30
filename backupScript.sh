#!/bin/bash

source_dir="/home/codespace/playground"
destination_dir="/home/codespace/playground/backup"

retention_days=7

timestamp=$(date +%Y-%m-%d_%H-%M-%S)
archive_name="backup_$timestamp.tar.gz"
full_backup_path="$destination_dir/$archive_name"

mkdir -p "$destination_dir"

echo "starting backup"

tar -czf "$full_backup_path" -C "$(dirname "$source_dir")" "$(basename "$source_dir")"

if [ $? -eq 0 ]; then
	echo "Backup successfull"
else 
	echo "Backup did not happen"
	exit 1
fi
# echo "Removing  old backup older then $retention_days\"
#find"$backup_dir\" -type f -name \"backup_*.tar.gz\" -mtime +$retention_days -delete

echo "Finished"
