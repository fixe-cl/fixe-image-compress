# Fixer Image Compress

A macOS shell script to batch compress and resize PNG, JPG, JPEG, and WebP images using ImageMagick.

## Features

- Automatically resizes images to a maximum width
- Compresses images to a specified quality level
- Converts images to your desired format (WebP, JPG, PNG)
- Outputs compressed images to a numbered `compressed` folder
- Checks for ImageMagick and offers to install it via Homebrew
- Provides helpful feedback on the compression process

## Installation

### Option 1: Global Installation (Recommended)

```bash
cd /path/to/quick-compressor
bash install.sh
```

After installation, you can use the command from any directory:

```bash
fixeimagecompress [OPTIONS]
```

### Option 2: Manual Installation

Copy the `compress.sh` file to `/usr/local/bin`:

```bash
sudo cp compress.sh /usr/local/bin/fixeimagecompress
sudo chmod +x /usr/local/bin/fixeimagecompress
```

### Option 3: Run from Repository

```bash
cd /path/to/quick-compressor
./compress.sh [OPTIONS]
```

## Usage

### Default Usage

Compress all images in the current folder with default settings (1600px max width, 80% quality, WebP format). Images smaller than the target size are not upscaled:

```bash
fixeimagecompress
```

### With Custom Options

```bash
fixeimagecompress --quality 90 --size 2000 --format jpg
```

Or using short options:

```bash
fixeimagecompress -q 90 -s 2000 -f jpg
```

## Options

| Option | Short | Default | Description |
|--------|-------|---------|-------------|
| `--quality` | `-q` | `80` | Image quality (1-100). Lower values = more compression |
| `--size` | `-s` | `1600` | Maximum width in pixels |
| `--format` | `-f` | `webp` | Output format: `webp`, `jpg`, `png` |
| `--input` | `-i` | `./` | Input directory containing images |
| `--output` | `-o` | `./` | Output directory for compressed images |
| `--help` | `-h` | N/A | Display help message |

## Examples

### Basic compression (default settings)
```bash
fixeimagecompress
```

### High-quality compression
```bash
fixeimagecompress -q 95 -s 2000
```

### Aggressive compression with smaller size
```bash
fixeimagecompress -q 60 -s 800
```

### Convert to JPG with high quality
```bash
fixeimagecompress --format jpg --quality 85
```

### Convert to PNG (lossless)
```bash
fixeimagecompress --format png
```

### Process images from a different directory
```bash
fixeimagecompress -i ~/Downloads
```

### Save output to a different directory
```bash
fixeimagecompress -o ~/Desktop/compressed-images
```

### Process images from one directory and save to another
```bash
fixeimagecompress -i ~/Downloads -o ~/Desktop/output
```

### Complete example with all options
```bash
fixeimagecompress -i ~/photos -o ~/compressed-photos -q 85 -s 1200 -f jpg
```

## Output

The script will:

1. Create a new folder called `compressed` (or `compressed_2`, `compressed_3`, etc. if those already exist)
2. Process all PNG, JPG, JPEG, and WebP images in the current folder
3. Save converted images in the output folder with the specified format
4. Display the number of images processed and the output folder name

### Example Output

```
Creating folder: compressed
Processing 5 image(s)...
  Quality: 80%
  Max width: 1600px
  Output format: webp
✓ Images compressed successfully in compressed
  Found images: 5
  Output images: 5
```

## Requirements

- macOS
- Homebrew (for ImageMagick installation)
- ImageMagick (will be installed automatically if not present)

## Error Handling

- **No images found**: The script will exit gracefully with a message
- **Invalid parameters**: The script will validate input ranges and notify you of errors
- **ImageMagick not installed**: The script will ask if you'd like to install it via Homebrew

## Uninstall

If installed globally, remove the command:

```bash
sudo rm /usr/local/bin/fixeimagecompress
```

## License

MIT
