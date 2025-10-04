#!/bin/bash

if [ -z "$1" ] || [ -z "$2" ]; then
	echo "Error, Please provide 2 arguments!!"
	exit 1
fi	

writefile="$1"
writestr="$2"

dir_path=$(dirname "$writefile")

mkdir -p "$dir_path"


echo "$writestr" > "$writefile"
