#!/bin/bash

disk_usage=(df -HT)

while IFS= read -r line
do  
    echo "$line"
done <<< $disk_usage