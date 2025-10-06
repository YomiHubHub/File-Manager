#!/bin/bash

echo "Welcome to the world of Bash"

echo "Today's Date is $(Date)"

SMALL="Small"
MEDIUM="Medium"
LARGE="Large"

mkdir -p $SMALL $MEDIUM $LARGE

for file in *; do
    if [ -d "$file" ]; then
        continue
    fi

    size=$(stat -c%s "file")
    
    if [ $size -lt 1048576 ]; then
    mv "$file" $SMALL/
    elif [ $size -lt 10485760 ]; then
    mv "$file" $MEDIUM/
    else
    mv "$file" $LARGE/
    fi
    done

tar -czf organized_files.tar.gz $SMALL $MEDIUM $LARGE

echo "Files Organized and Archived into organized_files.tar.gz"

