#!/bin/bash

if [ $# -lt 2 ]; then
    echo "Error: Please provide 2 arguments!!"
    exit 1
fi

filesdir="$1"
searchstr="$2"

if [ ! -d "$filesdir" ]; then
    echo "Error: '$filesdir' does not represent a directory!!"
    exit 1
fi

fileCount=$(grep -rl "$searchstr" "$filesdir" | wc -l)
matchCount=$(grep -r "$searchstr" "$filesdir" | wc -l)

echo "The number of files are $fileCount and the number of matching lines are $matchCount"

