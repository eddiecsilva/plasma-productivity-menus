# Convert PNG to JPEG (Optimized)

<!-- CHANGELOG: v1.3.4 - Added documentation -->

## Purpose

Convert PNG image sequences or graphics to optimized JPEG format for web delivery, social media, and faster processing.

## Workflow Context

Used for:
- Thumbnail generation
- Social media image distribution
- Web delivery optimization
- Faster processing in NLEs

## Script

```bash
#!/bin/bash
# Convert PNG images to optimized JPEG
# Usage: ./convert_png_to_jpeg_optimized.sh <input> <output> [quality] [dimensions]
```

## Parameters

| Parameter | Type | Required | Description |
|-----------|------|----------|-------------|
| `<input>` | string | Yes | Path to PNG file or directory |
| `<output>` | string | Yes | Output JPEG file or directory |
| `[quality]` | integer | No | JPEG quality (default: 85, range: 1-100) |
| `[dimensions]` | string | No | Resize dimensions (default: original, format: WIDTHxHEIGHT) |

## Example Usage

```bash
# Convert single PNG to high-quality JPEG
./convert_png_to_jpeg_optimized.sh "graphic.png" "graphic.jpg" 90

# Convert entire directory with quality 80
./convert_png_to_jpeg_optimized.sh "thumbnails/" "thumbs/" 80

# Convert and resize to 1920x1080
./convert_png_to_jpeg_optimized.sh "poster.png" "poster.web" 85 1920x1080

# Convert sequence batch
./convert_png_to_jpeg_optimized.sh "frame_*.png" "output/" 95
```

## What It Does

1. **Reads PNG input** - Loads PNG image(s)
2. **Optimizes JPEG** - Applies quality settings and compression
3. **Optional resizing** - Scales to specified dimensions
4. **Preserves metadata** - Maintains EXIF and custom data when possible

## Technical Details

### Quality Settings

| Quality | Compression | File Size (10MB PNG) | Visual Quality |
|---------|-------------|----------------------|----------------|
| 100 | Minimal | ~9.5 MB | Lossless |
| 90 | Low | ~2.5 MB | Indistinguishable |
| 85 | Medium | ~1.5 MB | Excellent |
| 75 | Medium-High | ~800 KB | Very Good |
| 60 | High | ~400 KB | Good |

### Color Space

- **Input**: PNG supports 8-bit and 16-bit color
- **Output**: JPEG 8-bit RGB or sRGB
- **Alpha**: PNG alpha converted to white background

## Best Practices

1. **Quality 85-90** - Best balance of size and quality for most uses
2. **Test before batch** - Verify output quality on sample images
3. **Resize appropriately** - Don't exceed delivery platform requirements
4. **Keep originals** - Always preserve PNG source files

## Use Cases

### Thumbnail Generation
```bash
# Create web thumbnails
./convert_png_to_jpeg_optimized.sh "thumbnails/" "web_thumbs/" 85 640x360
```

### Social Media Images
```bash
# Optimize for Instagram
./convert_png_to_jpeg_optimized.sh "social_posts/" "instagram/" 90 1080x1080
```

### Web Delivery
```bash
# Web-optimized images
./convert_png_to_jpeg_optimized.sh "gallery/" "web/" 80
```

## Related Documentation

- [Export Focus Frames](./EXPORT_FOCUS_FRAMES.md)
- [Encode Video H.265](./ENCODE_VIDEO_H265.md)
- [Create Project Structure](./CREATE_PROJECT_STRUCTURE.md)