#!/bin/bash

TIME=$(date +"%Y%m%d_%H%M%S")

FOLDER="${USER}_$TIME"
#FILE="oz_${TIME}.txt"
FILECOUNT=1

mkdir "$FOLDER"

echo "creating folder... $FOLDER"

cd "$FOLDER"

while [ $FILECOUNT -le 25 ]
do

	FILE="oz_${FILECOUNT}.txt"

	touch "$FILE"

	echo "creating file... $FILE"

	echo "todays date $(date)" >> "$FILE"
	
	((FILECOUNT++))
done

ls

#cd "$(pwd)/$FOLDER"
