# Locate hdcd-encoded audio files

These bash scripts will traverse a music library and identify hdcd-encoded tracks.

(Only works for lossless audio formats).

Tested on Linux, Cygwin, and MacOS.  Requires ```ffmpeg``` to be installed.

The script ```findhdcd.sh``` will check the **first** audio file in a directory for hdcd encoding and will identify and highlight if it features **peak_extend**, **max_gain_adj** and/or **transient_filter**.

Using no arguments, it will search for .m4a, .flac, .wav, .aiff, .alac, and .wma files.
```bash
findhdcd.sh
```

Alternately you can give it an argument to look for a specific file extension.
```bash
findhdcd.sh flac
```

The script ```listhdcd.sh``` will list **all** audio files of the given extension and will identify whether they're hdcd-encoded.  There's no further analysis done, it just prints out the parsed hdcd line.
This script runs much more slowly and provides more complete data.

Using no arguments will list all files of type .m4a, .flac, .wav, .aiff, .alac, and .wma.
```
listhdcd.sh
```

Or a custom file extension can be provided.
```bash
listhdcd.sh m4a
```

Think of ```findhdcd.sh``` as a tool for finding folders with an hdcd-encoded file, and ```listhdcd.sh``` for getting details about _all_ files within that folder.

