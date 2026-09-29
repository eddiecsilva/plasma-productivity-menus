# Export Focus Frames

<!-- CHANGELOG: v1.3.4 - Added documentation -->

## Purpose

Extract key frames from video footage to create focus reference strips for color grading, VFX, and editorial review.

## Workflow Context

Used in:
- Color grading reference creation
- VFX planning and pre-visualization
- Editorial review and selection
- Client presentation materials

## Script

```bash
#!/bin/bash
# Export focus frames from video
# Usage: ./export_focus_frames.sh <input> <output> [frame_count] [interval]
```

## Parameters

| Parameter | Type | Required | Description |
|-----------|------|----------|-------------|
| `<input>` | string | Yes | Path to video file |
| `<output>` | string | Yes | Output directory for frames |
| `[frame_count]` | integer | No | Number of frames to extract (default: 100) |
| `[interval]` | integer | No | Frame interval between exports (default: 30) |

## Example Usage

```bash
# Export 100 frames every 30 frames
./export_focus_frames.sh "interview_final.mp4" "focus_frames/" 100 30

# Export 50 frames from 4K footage
./export_focus_frames.sh "4k_footage.mov" "frames/" 50 60
```

## What It Does

1. **Analyzes video duration** - Calculates total frames and duration
2. **Determines sampling rate** - Applies frame interval for even distribution
3. **Extracts frames** - Captures individual frames as images
4. **Organizes output** - Names frames sequentially with metadata

## Output Format

```
{output}/
├── frame_0001.png
├── frame_0002.png
├── frame_0003.png
...
└── frame_0100.png

frame_0001.png (metadata):
- Time: 00:00:00:00
- Frame rate: 24 fps
- Resolution: 1920x1080
```

## Technical Details

### Frame Extraction

- **Format**: PNG (lossless, 16-bit color)
- **Color space**: Preserves original video color space
- **Resolution**: Matches source video resolution
- **Naming**: Sequential 4-digit numbering

### Sampling Strategy

- **Even distribution** - Frames spread evenly across video duration
- **Configurable interval** - Adjust based on video length and needs
- **Minimum spacing** - Ensures frames don't overlap

## Best Practices

1. **Sample appropriately** - Use higher frame counts for longer videos
2. **Include timestamps** - Metadata helps locate frames in timeline
3. **Organize by clip** - Create separate folders for multi-clip sequences
4. **Backup originals** - Always keep source video intact

## Use Cases

### Color Grading
```bash
# Create color reference strip
./export_focus_frames.sh "scene_final.mov" "color_ref/" 50 24
```

### VFX Planning
```bash
# Extract action sequences
./export_focus_frames.sh "stunt_sequence.mp4" "vfx_frames/" 100 15
```

### Client Review
```bash
# Create preview strip
./export_focus_frames.sh "cut_v1.mp4" "client_review/" 30 60
```

## Related Documentation

- [Extract PCM Audio](./EXTRACT_AUDIO_PCM.md)
- [Generate Video Proxy](./GENERATE_VIDEO_PROXY.md)
- [Encode Video H.265](./ENCODE_VIDEO_H265.md)
