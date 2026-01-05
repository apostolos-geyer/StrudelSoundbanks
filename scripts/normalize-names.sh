#!/bin/bash
# Normalize folder and file names for Strudel/URL compatibility
# - Removes "++ " prefix from folders
# - Replaces spaces with underscores
# - Converts to lowercase
# - Removes special characters

set -e

SAMPLES_DIR="${1:-.}"

if [ ! -d "$SAMPLES_DIR" ]; then
    echo "Error: Directory '$SAMPLES_DIR' not found"
    exit 1
fi

echo "Normalizing names in: $SAMPLES_DIR"

# Function to normalize a name
normalize_name() {
    echo "$1" | \
        sed 's/^++ //' | \
        sed 's/^++//' | \
        tr '[:upper:]' '[:lower:]' | \
        sed 's/ /_/g' | \
        sed 's/[^a-z0-9._-]//g' | \
        sed 's/__*/_/g' | \
        sed 's/^_//' | \
        sed 's/_$//'
}

# Rename directories first (from deepest to shallowest to avoid path issues)
find "$SAMPLES_DIR" -depth -type d | while read -r dir; do
    dirname=$(dirname "$dir")
    basename=$(basename "$dir")
    newname=$(normalize_name "$basename")

    if [ "$basename" != "$newname" ] && [ -n "$newname" ]; then
        newpath="$dirname/$newname"
        if [ ! -e "$newpath" ]; then
            echo "Renaming dir: $basename -> $newname"
            mv "$dir" "$newpath"
        else
            echo "Warning: Cannot rename '$basename' - '$newname' already exists"
        fi
    fi
done

# Rename files
find "$SAMPLES_DIR" -type f -name "*.wav" | while read -r file; do
    dirname=$(dirname "$file")
    basename=$(basename "$file" .wav)
    newname=$(normalize_name "$basename")

    if [ "$basename" != "$newname" ] && [ -n "$newname" ]; then
        newpath="$dirname/${newname}.wav"
        if [ ! -e "$newpath" ]; then
            echo "Renaming file: $basename.wav -> ${newname}.wav"
            mv "$file" "$newpath"
        else
            echo "Warning: Cannot rename '$basename.wav' - '${newname}.wav' already exists"
        fi
    fi
done

echo "Done normalizing names!"
