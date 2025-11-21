#!/bin/bash
find . -name \*.m4a | while read i; do
    echo "$i:"
    ffmpeg -i "$i" -af hdcd -c:a pcm_s24le -f null - 2>&1 | grep HDCD.detected..yes
done

