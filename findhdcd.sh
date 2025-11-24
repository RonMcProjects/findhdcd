#!/bin/bash
# Start the search at the root directory of the music files.

# Check for file extension argument, use m4a by default
if [ "$1" != "" ]; then
    fileext="$1"
else
    fileext="m4a"
fi

enabledstr="peak_extend: enabled"

dirs=()
while IFS= read -r dir; do
    dirs+=("$dir")
done < <(find . -type d)

for i in "${dirs[@]}"; do
    # Get the first filename of the directory.
    filename=$(ls -1 "${i}"/*.${fileext} 2> /dev/null | head -1)
    # If there's a music file there:
    if [ "${filename}" != "" ]; then
        # Check for hdcd encoding.
        found=$(ffmpeg -i "${filename}" -af hdcd -c:a pcm_s24le -f null - 2>&1 | grep HDCD.detected..yes)
        if [ "${found}" != "" ]; then
            # Print the name of the first file in the directory if hdcd encoded.
            echo -n "${filename} "
            if [[ "${found}" == *"${enabledstr}"* ]]; then
                echo -e "\\033[1m${enabledstr}\\033[0m"
            else
                echo
            fi
        fi
    fi
done

