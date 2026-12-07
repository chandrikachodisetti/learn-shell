#!/bin/bash

disk_usage=$(df -HT | grep -v Filesystem)
usage_threshold=20

while IFS= read -r line
do  
    usage=$(echo $line | awk '{print $6}'| cut -d "%" -f1)
    partition=$(echo $line | awk '{print $7}')
if [ "$usage" -ge "$usage_threshold" ]; then
  echo -e message+="high disk usage on $partition : $usage"
fi
done <<< $disk_usage
 echo -e "message"

