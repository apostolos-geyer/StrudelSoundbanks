#!/bin/bash
# Main setup script for StrudelSoundbanks
# This script normalizes sample names and generates strudel.json

set -e

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
SAMPLES_DIR="${1:-$SCRIPT_DIR/samples}"

echo "=== Strudel Soundbank Setup ==="
echo ""

# Check if samples directory exists
if [ ! -d "$SAMPLES_DIR" ]; then
    echo "Error: Samples directory not found at: $SAMPLES_DIR"
    echo ""
    echo "Usage: ./setup.sh [samples-directory]"
    echo ""
    echo "If you have a drumkit folder, first move/rename it to 'samples':"
    echo "  mv 'Praizewa Tomo Drumkit' samples"
    exit 1
fi

echo "Samples directory: $SAMPLES_DIR"
echo ""

# Step 1: Normalize names
echo "Step 1: Normalizing folder and file names..."
echo "----------------------------------------"
"$SCRIPT_DIR/scripts/normalize-names.sh" "$SAMPLES_DIR"
echo ""

# Step 2: Generate strudel.json
echo "Step 2: Generating strudel.json..."
echo "----------------------------------------"
"$SCRIPT_DIR/scripts/generate-strudel-json.sh" "$SAMPLES_DIR"
echo ""

echo "=== Setup Complete ==="
echo ""
echo "Next steps:"
echo "1. Commit and push to GitHub"
echo "2. Enable GitHub Pages in repo settings"
echo "3. Use in Strudel:"
echo ""
echo "   samples('github:YOUR_USERNAME/StrudelSoundbanks/samples')"
echo ""
