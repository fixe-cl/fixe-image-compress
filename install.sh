#!/bin/bash

SCRIPT_DIR="$( cd "$( dirname "${BASH_SOURCE[0]}" )" && pwd )"
SCRIPT_PATH="$SCRIPT_DIR/compress.sh"

if [ ! -f "$SCRIPT_PATH" ]; then
    echo "Error: compress.sh not found in $SCRIPT_DIR"
    exit 1
fi

# Copy to /usr/local/bin and make executable
echo "Installing fixeimagecompress command globally..."
sudo cp "$SCRIPT_PATH" /usr/local/bin/fixeimagecompress
sudo chmod +x /usr/local/bin/fixeimagecompress

if [ $? -eq 0 ]; then
    echo "✓ Installation complete!"
    echo "You can now run 'fixeimagecompress' from any directory."
else
    echo "✗ Installation failed."
    exit 1
fi
