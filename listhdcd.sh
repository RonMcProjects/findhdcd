#!/bin/bash

# Check arguments for file type, otherwise use default file types.
if [ "$1" != "" ]; then
    fileext=".*\.$1"
else
    fileext='.*\.\(m4a\|flac\|wav\|aiff\|aif\|wma\|alac\)$'
fi

# Make a list of the files to investigate.
files=()
while IFS= read -r file; do
    files+=("$file")
done < <(find . -type f -regex ${fileext})

# Print out the file name and the parsed hdcd data if there is any.
for i in "${files[@]}"; do
    echo "$i:"
    ffmpeg -i "$i" -af hdcd -c:a pcm_s24le -f null - 2>&1 | grep HDCD.detected..yes
done

