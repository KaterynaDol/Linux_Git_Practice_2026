#!/bin/bash

# Monitor disk usage and display the largest files and directories.

thresholder=50

disk_usage=$(df / | tail -n +2 | awk '{print $5}' | sed 's/%//')

#if [ "$disk_usage" -gt "$thresholder" ]

if ((disk_usage >= thresholder))
then
    echo "Disk usage is at or above $thresholder%"
    sudo du -ah / 2>/dev/null | sort -rh | head -10
else
    echo "Disk usage is below $thresholder%"
fi
