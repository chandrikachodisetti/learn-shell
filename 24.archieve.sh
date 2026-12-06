#!/bin/bash

source_dir=$1
desti_dir=$2
days=${3:-14}
R="\e[31m"
G="\e[32m"
Y="\e[33m"
N="\e[0m"

usage(){
   echo -e "${R}usage:: $0 [source_dir ] [desti_dir]or [taking default days(14)${N}]"
   exit 1
}

if [ -z $source_dir ] || [ -z $desti_dir ]; then
  echo "EITHER SOURCE AND DESTINATION  directories ARE MISSING"
  usage
fi

if [ ! -d "$source_dir" ]; then
   echo -e  "${R}ERROR:: THIS $source_dir DOES NOT EXIST${N}"
   exit 1
fi

if [ ! -d "$desti_dir" ]; then
   echo -e  "${R}ERROR:: THIS $desti_dir DOES NOT EXIST${N}"
   exit 1
fi

echo "scanning files older than $days days  in $source_dir"
files_to_archieve="$(find $source_dir -name "*.log" -type f -mtime +$days)"

if [ -z "$files_to_archieve" ]; then
    echo " no log file found older than $days days"
    exit 0
fi
timestamp=$(date +%Y-%m-%d-%H-%M-%S)

file_name="$desti_dir/logs-$timestamp.tar.gz"

tar -czf  $file_name $files_to_archieve

if [ $? -ne 0 ]; then
   echo "logs archival is failed"
else 
   echo "logs archival is success"
fi

while IFS= read -r line
do  
    echo "files is going to deleted :$line"
    rm -f $line 
    echo "files deleted sucessfully:$line"
done <<< "$files_to_archieve"
