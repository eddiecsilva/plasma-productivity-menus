# Convert PNG to optimized JPEG

**Script:** `convert-png-to-jpeg-optimized.sh` · **Menu:** Creator Toolkit → Convert PNG to Optimized JPEG

Converts PNG images to JPEG at quality 80, using ImageMagick (`convert`).

## Usage

- **Menu:** select one or more PNG files and choose the action.
- **Terminal:** `./convert-png-to-jpeg-optimized.sh image.png other.png`

## Output

- A `jpeg/` folder next to each input file, with the same name and a `.jpg` extension.
- If a file fails, the script continues with the others and exits with status 1.
