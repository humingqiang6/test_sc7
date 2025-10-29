#!/bin/bash

# Generate a random filename using timestamp and random number to avoid extension issues
fileName=$(date +%s%N)_$RANDOM.txt

# Get the list of processes and save to the file
ps aux > "$fileName"

echo "Process list saved to $fileName"