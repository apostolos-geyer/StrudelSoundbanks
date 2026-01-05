#!/bin/bash
# Generate strudel.json for GitHub hosting
#
# Usage: ./generate-strudel-json.sh <samples-dir> <github-user> <repo-name> [branch]
#
# Example:
#   ./generate-strudel-json.sh samples stoli StrudelSoundbanks main

set -e

SAMPLES_DIR="${1:-.}"
GITHUB_USER="${2}"
REPO_NAME="${3}"
BRANCH="${4:-main}"

if [ -z "$GITHUB_USER" ] || [ -z "$REPO_NAME" ]; then
    echo "Usage: ./generate-strudel-json.sh <samples-dir> <github-user> <repo-name> [branch]"
    echo ""
    echo "Example:"
    echo "  ./generate-strudel-json.sh samples stoli StrudelSoundbanks main"
    exit 1
fi

if [ ! -d "$SAMPLES_DIR" ]; then
    echo "Error: Directory '$SAMPLES_DIR' not found"
    exit 1
fi

BASE_URL="https://raw.githubusercontent.com/${GITHUB_USER}/${REPO_NAME}/${BRANCH}/samples/"

echo "Generating strudel.json..."
echo "Base URL: $BASE_URL"

# Start JSON
echo "{" > "$SAMPLES_DIR/strudel.json"
echo "  \"_base\": \"$BASE_URL\"," >> "$SAMPLES_DIR/strudel.json"

# Get all subdirectories and process them
FIRST=true
for dir in "$SAMPLES_DIR"/*/; do
    if [ -d "$dir" ]; then
        SOUND_NAME=$(basename "$dir")

        # Get all audio files in this directory, sorted
        FILES=$(find "$dir" -maxdepth 1 -type f \( -name "*.wav" -o -name "*.mp3" -o -name "*.ogg" \) | sort)

        if [ -n "$FILES" ]; then
            # Add comma before all entries except the first
            if [ "$FIRST" = true ]; then
                FIRST=false
            else
                echo "," >> "$SAMPLES_DIR/strudel.json"
            fi

            # Count files
            FILE_COUNT=$(echo "$FILES" | wc -l | tr -d ' ')

            if [ "$FILE_COUNT" -eq 1 ]; then
                # Single file - output as string
                FILENAME=$(basename "$FILES")
                printf "  \"%s\": \"%s/%s\"" "$SOUND_NAME" "$SOUND_NAME" "$FILENAME" >> "$SAMPLES_DIR/strudel.json"
            else
                # Multiple files - output as array
                printf "  \"%s\": [\n" "$SOUND_NAME" >> "$SAMPLES_DIR/strudel.json"
                INNER_FIRST=true
                echo "$FILES" | while read -r file; do
                    FILENAME=$(basename "$file")
                    if [ "$INNER_FIRST" = true ]; then
                        INNER_FIRST=false
                        printf "    \"%s/%s\"" "$SOUND_NAME" "$FILENAME"
                    else
                        printf ",\n    \"%s/%s\"" "$SOUND_NAME" "$FILENAME"
                    fi
                done >> "$SAMPLES_DIR/strudel.json"
                printf "\n  ]" >> "$SAMPLES_DIR/strudel.json"
            fi
        fi
    fi
done

echo "" >> "$SAMPLES_DIR/strudel.json"
echo "}" >> "$SAMPLES_DIR/strudel.json"

echo ""
echo "Generated: $SAMPLES_DIR/strudel.json"
echo ""
echo "After pushing to GitHub, use in Strudel:"
echo ""
echo "  samples('github:${GITHUB_USER}/${REPO_NAME}')"
echo ""
echo "Or directly:"
echo "  samples('${BASE_URL}strudel.json')"
