#!/bin/bash

source_dir=$1
days=${2:-14}

usage(){
   echo "usage:: $0 [source_dir ] or taking default days(14)]"
   exit 1
}

if [ -z $source_dir ]; then
    echo "ERROR:: missing parameters"
    usage
fi