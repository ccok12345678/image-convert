# Image Converter

A powerful bash script for batch converting images between different formats using ImageMagick.

## Features

- 🖼️ **Batch conversion** - Convert multiple images at once
- 🎨 **Multiple format support** - jpg, png, webp, gif, bmp, tiff, and more
- 🎚️ **Quality control** - Adjust quality for lossy formats (1-100)
- 📐 **Image resizing** - Resize images during conversion
- 📁 **Directory structure** - Preserve or flatten directory structure
- 🎯 **Selective conversion** - Filter by specific file extensions
- 📊 **Progress tracking** - Real-time progress with success/failure counts
- 🎨 **Color-coded output** - Easy-to-read terminal feedback

## Prerequisites

You need ImageMagick installed on your system. 

### Installation

**macOS (Homebrew):**
```bash
brew install imagemagick
```

**Ubuntu/Debian:**
```bash
sudo apt-get install imagemagick
```

**Windows:**
Download from [ImageMagick official website](https://imagemagick.org/script/download.php)

**Verify installation:**
```bash
magick --version
```

## Installation

1. Make the script executable:
```bash
chmod +x img-convert.sh
```

2. Run the script from the same directory.

## Usage

### Basic Syntax

```bash
./img-convert.sh -i <input_dir> -o <output_dir> -f <format> [options]
```

### Required Arguments

| Argument | Description |
|----------|-------------|
| `-i <input_dir>` | Input directory containing images |
| `-o <output_dir>` | Output directory for converted images |
| `-f <format>` | Target format (jpg, png, webp, gif, bmp, tiff, etc.) |

### Optional Arguments

| Argument | Description | Default |
|----------|-------------|---------|
| `-q <quality>` | Quality for lossy formats (1-100) | 90 |
| `-r <resize>` | Resize images (e.g., 1920x1080, 50%, 800x) | - |
| `-e <extensions>` | Input file extensions (comma-separated) | jpg,jpeg,png,gif,bmp,tiff,webp |
| `-p` | Preserve directory structure | false |
| `-h` | Display help message | - |

## Examples

### Basic Conversion

Convert all images in `photos` folder to WebP:
```bash
./img-convert.sh -i ./photos -o ./converted -f webp
```

### Convert with Quality Setting

Convert to WebP with 85% quality:
```bash
./img-convert.sh -i ./photos -o ./converted -f webp -q 85
```

### Convert and Resize

Convert to JPG and resize to 1920x1080:
```bash
./img-convert.sh -i ./images -o ./output -f jpg -r 1920x1080
```

Resize by percentage:
```bash
./img-convert.sh -i ./images -o ./output -f jpg -r 50%
```

Resize width only (preserve aspect ratio):
```bash
./img-convert.sh -i ./images -o ./output -f jpg -r 800x
```

### Convert Specific File Types

Convert only JPG and JPEG files to PNG:
```bash
./img-convert.sh -i ./pics -o ./out -f png -e 'jpg,jpeg'
```

### Preserve Directory Structure

Keep the same folder structure in output:
```bash
./img-convert.sh -i ./photos -o ./converted -f webp -p
```

### Complex Example

Convert PNG and BMP to WebP, resize to 1920x1080, quality 85, preserve structure:
```bash
./img-convert.sh -i ./source -o ./dest -f webp -q 85 -r 1920x1080 -e 'png,bmp' -p
```

## Supported Formats

### Input Formats
- JPG/JPEG
- PNG
- GIF
- BMP
- TIFF
- WebP
- And many more supported by ImageMagick

### Output Formats
Any format supported by ImageMagick, including:
- **jpg** - Good for photographs
- **png** - Good for graphics with transparency
- **webp** - Modern format with great compression
- **gif** - For simple animations
- **bmp** - Uncompressed bitmap
- **tiff** - High quality, large files
- **ico** - For icons
- **pdf** - For documents

## Resize Options

The resize parameter (`-r`) accepts various formats:

| Format | Description | Example |
|--------|-------------|---------|
| `WIDTHxHEIGHT` | Exact dimensions (may distort) | `1920x1080` |
| `WIDTHxHEIGHT!` | Force exact dimensions | `800x600!` |
| `WIDTH%` | Percentage of original | `50%` |
| `WIDTHx` | Width only (preserve ratio) | `1920x` |
| `xHEIGHT` | Height only (preserve ratio) | `x1080` |
| `WIDTHxHEIGHT>` | Shrink only if larger | `1920x1080>` |
| `WIDTHxHEIGHT<` | Enlarge only if smaller | `1920x1080<` |

## Output

The script provides real-time feedback:

```
Found 15 image(s) to convert
Converting to: webp
Quality: 90

[1/15] Converting: photo1.jpg ✓
[2/15] Converting: photo2.png ✓
[3/15] Converting: photo3.jpg ✓
...

================================
Conversion Complete!
================================
Total: 15
Success: 15
Output directory: ./converted
```

## Troubleshooting

### "magick: command not found"
Install ImageMagick using your package manager (see Prerequisites section).

### "Permission denied"
Make the script executable:
```bash
chmod +x img-convert.sh
```

### "No images found"
Check:
- Input directory path is correct
- Image files have matching extensions
- Use `-e` to specify correct extensions

### Quality has no effect
Quality only affects lossy formats like JPG, WebP. PNG is lossless by default.

## Performance Tips

- For large batches, consider running on a machine with multiple CPU cores
- WebP format offers best compression for web use
- Use quality 85-90 for good balance between size and quality
- Resize before converting for faster processing

## License

This project is open source and available under the MIT License.

## Author

Created for efficient batch image processing workflows.
