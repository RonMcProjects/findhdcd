#!/bin/bash
# Start the search at the root directory of the music files.

shopt -s extglob

# Check for file extension argument, use some typical formats by default
if [ "$1" != "" ]; then
    fileext="$1"
else
    fileext='@(m4a|flac|wav|aiff|aif|wma|alac)'
fi

peakext_str="peak_extend: enabled"
filter_str="transient_filter: detected"
no_gain_adj_str="max_gain_adj: 0.0 dB"

# Locate directories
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
            echo -n "${filename} | "
            # Highlight the hdcd features that are enabled, if any.
            if [[ "${found}" == *"${peakext_str}"* ]]; then
                echo -ne "\\033[1m${peakext_str}\\033[0m | "
            fi
            if [[ "${found}" == *"${filter_str}"* ]]; then
                echo -ne "\\033[1m${filter_str}\\033[0m | "
            fi
            if [[ "${found}" != *"${no_gain_adj_str}"* ]]; then
                max_gain_adj=`echo "${found}" | cut -d, -f3`
                echo -ne "\\033[1m${max_gain_adj}\\033[0m | "
            fi
            echo
        fi
    fi
done

