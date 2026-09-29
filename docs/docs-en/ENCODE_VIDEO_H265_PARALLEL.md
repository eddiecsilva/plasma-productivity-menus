# Encode Video as H.265 (Parallel Processing)

<!-- CHANGELOG: v1.3.4 - Added documentation -->

## Purpose

Encode video using HEVC/H.265 codec with parallel processing for faster encoding times while maintaining high quality.

## Workflow Context

Used for:
- Final delivery of 4K and HDR content
- Archival storage optimization
- Web and streaming distribution
- Professional mastering

## Script

```bash
#!/bin/bash
# Encode video to H.265 with parallel processing
# Usage: ./encode_video_h265_parallel.sh <input> <output> [preset] [threads]
```

## Parameters

| Parameter | Type | Required | Description |
|-----------|------|----------|-------------|
| `<input>` | string | Yes | Path to source video file |
| `<output>` | string | Yes | Output H.265 file path |
| `[preset]` | string | No | Encoding preset (default: medium, options: ultrafast, superfast, veryfast, faster, fast, medium, slow, slower, veryslow) |
| `[threads]` | integer | No | Number of threads/cores (default: auto-detect) |

## Example Usage

```bash
# Standard quality with auto-threads
./encode_video_h265_parallel.sh "4k_source.mov" "4k_output.mp4"

# Maximum quality with 16 threads
./encode_video_h265_parallel.sh "film_raw.mov" "master_4k.mp4" slow 16

# Fast turnaround for preview
./encode_video_h265_parallel.sh "clip.mov" "preview.mp4" veryfast 8
```

## What It Does

1. **Analyzes source** - Detects resolution, frame rate, codec
2. **Encodes to H.265** - Uses HEVC codec for efficient compression
3. **Parallel processing** - Splits encoding across multiple cores
4. **Applies preset** - Balances quality vs encoding time

## Technical Details

### H.265 (HEVC) Advantages

| Metric | H.264 (AVC) | H.265 (HEVC) | Improvement |
|--------|-------------|--------------|-------------|
| Compression Efficiency | Baseline | 50% better | ~50% smaller files |
| 4K Support | Limited | Full | 4x resolution |
| HDR Support | No | Yes | 10-bit + HDR |
| Bit Depth | 8-bit | 10-bit, 12-bit | Higher quality |

### Preset Levels

| Preset | Quality | Encoding Time | Use Case |
|--------|---------|---------------|----------|
| ultrafast | Low | Fastest | Quick previews |
| veryfast | Medium | Fast | Time-sensitive |
| fast | Medium-High | Moderate | Balanced |
| medium | High | Normal | Standard delivery |
| slow | Higher | Slower | Quality-focused |
| slower | High | Slower | Mastering |
| veryslow | Maximum | Slowest | Archival masters |

### Thread Configuration

- **Auto-detect**: Uses available CPU cores
- **Manual override**: Specify thread count (typically 4-32)
- **Recommendation**: Match to CPU core count for optimal performance

## Best Practices

1. **Match delivery specs** - Select preset based on quality requirements
2. **Test encoding time** - Adjust threads based on CPU performance
3. **Verify quality** - Compare against H.264 reference when possible
4. **Consider compatibility** - H.265 has better support now but still check targets

## Use Cases

### 4K Master
```bash
# Encode 4K master with high quality
./encode_video_h265_parallel.sh "4k_master.mov" "4k_master.mp4" slow 16
```

### Streaming Delivery
```bash
# Optimize for streaming platforms
./encode_video_h265_parallel.sh "content.mp4" "stream.mp4" medium auto
```

### Quick Preview
```bash
# Fast turnaround for review
./encode_video_h265_parallel.sh "cut_v1.mov" "review.mp4" veryfast 8
```

## Related Documentation

- [Encode Video H.265](./ENCODE_VIDEO_H265.md)
- [Generate Video Proxy](./GENERATE_VIDEO_PROXY.md)
- [Export Focus Frames](./EXPORT_FOCUS_FRAMES.md)
