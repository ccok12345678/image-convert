#!/bin/bash

# Batch Image Converter using ImageMagick
# Converts images from one format to another

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

# Function to display usage
usage() {
    echo "Usage: $0 -i <input_dir> -o <output_dir> -f <format> [options]"
    echo ""
    echo "Required arguments:"
    echo "  -i <input_dir>    Input directory containing images"
    echo "  -o <output_dir>   Output directory for converted images"
    echo "  -f <format>       Target format (jpg, png, webp, gif, bmp, tiff, etc.)"
    echo ""
    echo "Optional arguments:"
    echo "  -q <quality>      Quality for lossy formats (1-100, default: 90)"
    echo "  -r <resize>       Resize images (e.g., 1920x1080, 50%, 800x)"
    echo "  -e <extensions>   Input file extensions (default: jpg,jpeg,png,gif,bmp,tiff,webp)"
    echo "  -p                Preserve directory structure"
    echo "  -h                Display this help message"
    echo ""
    echo "Examples:"
    echo "  $0 -i ./photos -o ./converted -f webp -q 85"
    echo "  $0 -i ./images -o ./output -f jpg -r 1920x1080"
    echo "  $0 -i ./pics -o ./out -f png -e 'jpg,jpeg' -p"
    exit 1
}

# Default values
QUALITY=100
INPUT_EXTENSIONS="jpg,jpeg,png,gif,bmp,tiff,webp"
PRESERVE_STRUCTURE=false
RESIZE=""

# Parse command line arguments
while getopts "i:o:f:q:r:e:ph" opt; do
    case $opt in
        i) INPUT_DIR="$OPTARG" ;;
        o) OUTPUT_DIR="$OPTARG" ;;
        f) FORMAT="$OPTARG" ;;
        q) QUALITY="$OPTARG" ;;
        r) RESIZE="$OPTARG" ;;
        e) INPUT_EXTENSIONS="$OPTARG" ;;
        p) PRESERVE_STRUCTURE=true ;;
        h) usage ;;
        *) usage ;;
    esac
done

# Check required arguments
if [ -z "$INPUT_DIR" ] || [ -z "$OUTPUT_DIR" ] || [ -z "$FORMAT" ]; then
    echo -e "${RED}Error: Missing required arguments${NC}"
    usage
fi

# Check if ImageMagick is installed
if ! command -v magick &> /dev/null; then
    echo -e "${RED}Error: ImageMagick (magick) is not installed${NC}"
    echo "Please install ImageMagick: https://imagemagick.org/script/download.php"
    exit 1
fi

# Check if input directory exists
if [ ! -d "$INPUT_DIR" ]; then
    echo -e "${RED}Error: Input directory '$INPUT_DIR' does not exist${NC}"
    exit 1
fi

# Create output directory if it doesn't exist
mkdir -p "$OUTPUT_DIR"

# Convert comma-separated extensions to array
IFS=',' read -ra EXTS <<< "$INPUT_EXTENSIONS"

# Build find command for multiple extensions
FIND_EXPR=""
for ext in "${EXTS[@]}"; do
    ext=$(echo "$ext" | xargs) # trim whitespace
    if [ -n "$FIND_EXPR" ]; then
        FIND_EXPR="$FIND_EXPR -o"
    fi
    FIND_EXPR="$FIND_EXPR -iname *.${ext}"
done

# Find all matching images
FILES=$(eval "find '$INPUT_DIR' -type f \( $FIND_EXPR \)")

if [ -z "$FILES" ]; then
    echo -e "${YELLOW}No images found in '$INPUT_DIR' with extensions: $INPUT_EXTENSIONS${NC}"
    exit 0
fi

# Count total files
TOTAL=$(echo "$FILES" | wc -l | xargs)
echo -e "${GREEN}Found $TOTAL image(s) to convert${NC}"
echo "Converting to: $FORMAT"
[ -n "$RESIZE" ] && echo "Resize: $RESIZE"
echo "Quality: $QUALITY"
echo ""

# Counter for progress
COUNT=0
SUCCESS=0
FAILED=0

# Process each file
while IFS= read -r file; do
    if [ -z "$file" ]; then
        continue
    fi

    COUNT=$((COUNT + 1))

    # Get relative path from input directory
    REL_PATH="${file#$INPUT_DIR/}"

    # Get filename without extension
    BASENAME=$(basename "$file")
    FILENAME="${BASENAME%.*}"

    # Determine output path
    if [ "$PRESERVE_STRUCTURE" = true ]; then
        # Preserve directory structure
        REL_DIR=$(dirname "$REL_PATH")
        OUT_DIR="$OUTPUT_DIR/$REL_DIR"
        mkdir -p "$OUT_DIR"
        OUTPUT_FILE="$OUT_DIR/${FILENAME}.${FORMAT}"
    else
        # Flat structure in output directory
        OUTPUT_FILE="$OUTPUT_DIR/${FILENAME}.${FORMAT}"
    fi

    # Build magick command
    CMD="magick '$file'"

    # Add resize if specified
    if [ -n "$RESIZE" ]; then
        CMD="$CMD -resize '$RESIZE'"
    fi

    # Add quality and output
    CMD="$CMD -quality $QUALITY '$OUTPUT_FILE'"

    # Execute conversion
    echo -ne "${YELLOW}[$COUNT/$TOTAL]${NC} Converting: $BASENAME"

    if eval "$CMD" 2>/dev/null; then
        echo -e " ${GREEN}✓${NC}"
        SUCCESS=$((SUCCESS + 1))
    else
        echo -e " ${RED}✗${NC}"
        FAILED=$((FAILED + 1))
    fi

done <<< "$FILES"

# Summary
echo ""
echo -e "${GREEN}================================${NC}"
echo -e "${GREEN}Conversion Complete!${NC}"
echo -e "${GREEN}================================${NC}"
echo "Total: $TOTAL"
echo -e "${GREEN}Success: $SUCCESS${NC}"
if [ $FAILED -gt 0 ]; then
    echo -e "${RED}Failed: $FAILED${NC}"
fi
echo "Output directory: $OUTPUT_DIR"
