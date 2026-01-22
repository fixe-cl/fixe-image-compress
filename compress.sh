#!/bin/bash

# Default values
QUALITY=80
SIZE=1600
FORMAT="webp"
INPUT="./"
OUTPUT="./"

# Function to display help
show_help() {
    cat << EOF
Usage: fixeimagecompress [OPTIONS]

Compress and resize PNG, JPG, JPEG, and WebP images.
Output images are saved to a 'compressed' folder (or 'compressed_2', etc. if it exists).

OPTIONS:
  -q, --quality NUM     Image quality (1-100) [default: 80]
  -s, --size NUM        Maximum width in pixels [default: 1600]
  -f, --format FORMAT   Output format: webp, jpg, png [default: webp]
  -i, --input DIR       Input directory containing images [default: ./]
  -o, --output DIR      Output directory for compressed images [default: ./]
  -h, --help            Show this help message

EXAMPLES:
  fixeimagecompress                                    # Use defaults
  fixeimagecompress --quality 90 --size 2000           # Custom quality and size
  fixeimagecompress -q 75 -s 800 -f jpg                # High compression, smaller size, JPG output
  fixeimagecompress -i ./images -o ./output            # Input and output directories
  fixeimagecompress -i ~/Downloads -o . -q 90          # Process Downloads, save in current dir

EOF
}

# Parse command-line arguments
while [[ $# -gt 0 ]]; do
    case $1 in
        -q|--quality)
            QUALITY="$2"
            shift 2
            ;;
        -s|--size)
            SIZE="$2"
            shift 2
            ;;
        -f|--format)
            FORMAT="$2"
            shift 2
            ;;
        -i|--input)
            INPUT="$2"
            shift 2
            ;;
        -o|--output)
            OUTPUT="$2"
            shift 2
            ;;
        -h|--help)
            show_help
            exit 0
            ;;
        *)
            echo "Unknown option: $1"
            show_help
            exit 1
            ;;
    esac
done

# Validate inputs
if ! [[ "$QUALITY" =~ ^[0-9]+$ ]] || [ "$QUALITY" -lt 1 ] || [ "$QUALITY" -gt 100 ]; then
    echo "Error: Quality must be a number between 1 and 100."
    exit 1
fi

if ! [[ "$SIZE" =~ ^[0-9]+$ ]] || [ "$SIZE" -lt 1 ]; then
    echo "Error: Size must be a positive number."
    exit 1
fi

if [[ ! "$FORMAT" =~ ^(webp|jpg|jpeg|png)$ ]]; then
    echo "Error: Format must be webp, jpg, jpeg, or png."
    exit 1
fi

# Check if ImageMagick is installed
if ! command -v magick &> /dev/null; then
    read -p "ImageMagick is not installed. Would you like to install it? (Y/n) " -n 1 -r
    echo
    if [[ $REPLY =~ ^[Yy]?$ ]]; then
        echo "Installing ImageMagick..."
        brew install imagemagick
        if [ $? -ne 0 ]; then
            echo "Failed to install ImageMagick. Exiting."
            exit 1
        fi
    else
        echo "ImageMagick is required. Exiting."
        exit 1
    fi
fi

# Enable nullglob to handle non-matching patterns gracefully
shopt -s nullglob

# Normalize paths - remove trailing slashes and handle defaults properly
INPUT="${INPUT%/}"
[ -z "$INPUT" ] && INPUT="."

# Store the original output value to check if it was default
OUTPUT_SPECIFIED="${OUTPUT}"
OUTPUT="${OUTPUT%/}"
[ -z "$OUTPUT" ] && OUTPUT="."

# Get list of image files from input directory (handle spaces, works on macOS bash 3)
images=()
while IFS= read -r -d '' file; do
    images+=("$file")
done < <(find "$INPUT" -maxdepth 1 \( -iname "*.png" -o -iname "*.jpg" -o -iname "*.jpeg" -o -iname "*.webp" \) -type f -print0)

# Check if any images exist
if [ ${#images[@]} -eq 0 ]; then
    echo "No PNG, JPG, JPEG, or WebP images found in $INPUT"
    exit 0
fi

# Find the next available compressed folder name in the output directory
COUNTER=1
FOLDER="$OUTPUT/compressed_$COUNTER"
while [ -d "$FOLDER" ]; do
    COUNTER=$((COUNTER + 1))
    FOLDER="$OUTPUT/compressed_$COUNTER"
done

echo "Creating folder: $FOLDER"
mkdir -p "$FOLDER"

# Resize and compress images
echo "Processing ${#images[@]} image(s)..."
echo "  Input directory: $INPUT"
echo "  Output directory: $FOLDER"
echo "  Quality: $QUALITY%"
echo "  Max width: ${SIZE}px"
echo "  Output format: $FORMAT"
# Use find with -print0 and xargs for proper handling of spaces in filenames
find "$INPUT" -maxdepth 1 \( -iname "*.png" -o -iname "*.jpg" -o -iname "*.jpeg" -o -iname "*.webp" \) -type f -print0 | xargs -0 magick mogrify -path "$FOLDER" -format "$FORMAT" -resize "${SIZE}x>" -quality "$QUALITY" -strip

if [ $? -eq 0 ]; then
    echo "✓ Images compressed successfully in $FOLDER"
    echo "  Found images: ${#images[@]}"
    ls "$FOLDER" | wc -l | xargs echo "  Output images:"
else
    echo "✗ Error processing images."
    exit 1
fi
