#!/bin/sh

# Check that exactly two arguments are provided
if [ $# -ne 2 ]; then
    echo "Error: Two arguments required."
    echo "Usage: $0 <filesdir> <searchstr>"
    exit 1
fi

filesdir=$1
searchstr=$2

# Check if filesdir is a valid directory
if [ ! -d "$filesdir" ]; then
    echo "Error: $filesdir is not a valid directory"
    exit 1
fi

# Count number of files in the directory (including subdirectories)
num_files=$(find "$filesdir" -type f | wc -l)

# Count number of matching lines across all files
num_matches=$(grep -r "$searchstr" "$filesdir" | wc -l)

# Print result
echo "The number of files are $num_files and the number of matching lines are $num_matches"

exit 0
