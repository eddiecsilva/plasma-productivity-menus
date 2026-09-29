# Generate Video Proxy (Parallel Processing)

<!-- CHANGELOG: v1.3.4 - Added documentation -->

## Purpose

Generate low-resolution proxy files for smooth editing of high-resolution footage on less powerful systems, using parallel processing for faster generation.

## Workflow Context

Used in:
- 4K and 8K footage editing workflows
- Multi-cam editing sessions
- Limited hardware environments
- Initial editing before final color grading

## Script

```bash
#!/bin/bash
# Generate video proxies with parallel processing
# Usage: ./generate_video_proxy_parallel.sh <input> <output> [resolution] [codec] [threads]
```

## Parameters

| Parameter | Type | Required | Description |
|-----------|------|----------|-------------|
| `<input>` | string | Yes | Path to source video file |
| `<output>` | string | Yes | Output directory for proxy files |
| `[resolution]` | string | No | Proxy resolution (default: 1280x720, options: 640x360, 1280x720, 1920x1080) |
| `[codec]` | string | No | Proxy codec (default: prores_422, options: prores_422, h264, mjpeg) |
| `[threads]` | integer | No | Number of threads for parallel processing (default: auto) |

## Example Usage

```bash
# Generate 720p ProRes proxies with 8 threads
./generate_video_proxy_parallel.sh "4k_footage.mov" "proxies/" 1280x720 prores_422 8

# Generate H.264 proxies for QuickTime editing
./generate_video_proxy_parallel.sh "4k_shoot.mp4" "qt_proxies/" 1920x1080 h264 auto

# Generate 1080p proxies for faster editing
./generate_video_proxy_parallel.sh "8k_source.mov" "8k_proxies/" 1920x1080 prores_422 16
```

## What It Does

1. **Analyzes source** - Detects resolution and properties
2. **Downscales video** - Reduces resolution to proxy level
3. **Re-encodes** - Creates optimized proxy format
4. **Parallel processing** - Processes multiple clips simultaneously when applicable
5. **Creates linking metadata** - Generates .xml or .sidecar files for Avid/NLE integration

## Technical Details

### Resolution Options

| Proxy Level | Resolution | Scale Factor | Use Case |
|-------------|------------|--------------|----------|
| Low | 640x360 | 1/4 | Very slow systems, initial assembly |
| Medium | 1280x720 | 1/2 | Standard proxy workflow |
| High | 1920x1080 | 2/3 | Better quality, still fast |

### Codec Options

| Codec | Quality | Compatibility | Best For |
|-------|---------|---------------|----------|
| ProRes 422 | High | Apple NLEs | Professional editing |
| H.264 | Medium | Universal | QuickTime, web-based editing |
| MJPEG | Medium-High | Legacy | Older software compatibility |

### Performance Impact

| Source Resolution | Proxy Resolution | Playback Speed (Standard PC) |
|-------------------|------------------|-------------------------------|
| 4K (3840x2160) | 720p (1280x720) | Smooth 60fps |
| 4K (3840x2160) | 1080p (1920x1080) | Smooth 30fps |
| 8K (7680x4320) | 720p (1280x720) | Smooth 60fps |
| 8K (7680x4320) | 1080p (1920x1080) | Smooth 30fps |

## Best Practices

1. **Generate early** - Create proxies before starting edit
2. **Match editing timeline** - Use proxy resolution for smooth playback
3. **Keep organized** - Store proxies in separate directory
4. **Delete after final cut** - Remove proxies after mastering to save space

## Use Cases

### 4K Editing Workflow
```bash
# Generate proxies for 4K footage
./generate_video_proxy_parallel.sh "4k_shoot.mov" "4k_proxies/" 1280x720 prores_422 8
```

### 8K Initial Edit
```bash
# Make 8K editable on standard hardware
./generate_video_proxy_parallel.sh "8k_raw.mov" "8k_editable/" 1280x720 prores_422 16
```

### Multi-Cam Session
```bash
# Generate proxies for all camera angles
./generate_video_proxy_parallel.sh "multi_cam_session/" "multi_proxies/" 1920x1080 h264 8
```

## Related Documentation

- [Generate Video Proxy](./GENERATE_VIDEO_PROXY.md)
- [Encode Video H.265](./ENCODE_VIDEO_H265.md)
- [Export Focus Frames](./EXPORT_FOCUS_FRAMES.md)