#!/bin/bash

# Start the search at the root directory of the music files.
find . -type d | while read i; do
    # Get the first filename of the directory.
    filename=`ls "$i"/*.m4a 2> /dev/null | head -1`
    # If there's a music file there:
    if [ "$filename" != "" ]; then
        # Check for hdcd encoding.
        found=$(ffmpeg -i "$filename" -af hdcd -c:a pcm_s24le -f null - 2>&1 | grep HDCD.detected..yes)
        if [ "$found" != "" ]; then
            # Print the name of the first file in the directory if hdcd encoded.
            echo "$filename"
        fi
    fi
done

