#!/bin/bash

if [ "$1" != "" ]; then
    fileext="$1"
else
    fileext="m4a"
fi

files=()
while IFS= read -r file; do
    files+=("$file")
done < <(find . -name \*."$fileext")

for i in "${files[@]}"; do
    echo "$i:"
    ffmpeg -i "$i" -af hdcd -c:a pcm_s24le -f null - 2>&1 | grep HDCD.detected..yes
done

