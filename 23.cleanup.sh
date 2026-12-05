#!/bin/bash

source_dir=$1
days=${2:-14}
R="\e[31m"
G="\e[32m"
Y="\e[33m"
N="\e[0m"

usage(){
   echo -e "${R}usage:: $0 [source_dir ] or [taking default days(14)${N}]"
   exit 1
}

if [ -z "$source_dir" ]; then
    echo "ERROR:: missing parameters"
    usage
fi

if [ ! -d "$source_dir" ]; then
   echo -e  "${R}ERROR:: THIS $source_dir DOES NOT EXIST${N}"
fi

echo "scanning files older than $days in $source_dir"
files_to_delete="$(find $source_dir -name "*.log" -type f -mtime +$days)"

if [ -z "files_to_delete" ]; then
    echo "in this $source_dir no file found older than $days"
    exit 0
fi

while IFS= read -r line
do  
    echo "files is going to deleted :$line"
    rm -f $line 
    echo "files deleted sucessfully:$line"
done <<< "$files_to_delete"


