#!/bin/bash

disk_usage=(df -HT | grep -v Filesystem)

while IFS= read -r line
do  
    echo "$line"
done <<< $disk_usage