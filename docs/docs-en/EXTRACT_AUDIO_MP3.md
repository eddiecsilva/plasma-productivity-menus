# Extract Audio as MP3

<!-- CHANGELOG: v1.3.4 - Added documentation -->

## Purpose

Extract audio from video files and convert to MP3 format with configurable quality settings.

## Workflow Context

Used for:
- Audio-only delivery versions
- Social media audio tracks
- Podcast and radio adaptation
- Archive storage optimization

## Script

```bash
#!/bin/bash
# Extract audio from video and convert to MP3
# Usage: ./extract_audio_mp3.sh <input> <output> [bitrate]
```

## Parameters

| Parameter | Type | Required | Description |
|-----------|------|----------|-------------|
| `<input>` | string | Yes | Path to video file |
| `<output>` | string | Yes | Output MP3 file path |
| `[bitrate]` | string | No | MP3 bitrate (default: 320kbps, options: 128, 192, 256, 320) |

## Example Usage

```bash
# Extract at maximum quality (320kbps)
./extract_audio_mp3.sh "movie_final.mp4" "movie_audio.mp3"

# Extract at standard quality (192kbps)
./extract_audio_mp3.sh "interview.mp4" "interview_audio.mp3" 192

# Extract at web quality (128kbps)
./extract_audio_mp3.sh "clip.mp4" "clip_audio.mp3" 128
```

## What It Does

1. **Extracts audio stream** - Pulls audio from video container
2. **Converts to MP3** - Encodes audio using MP3 codec
3. **Applies quality settings** - Configurable bitrate for size vs quality
4. **Preserves metadata** - Maintains ID3 tags when possible

## Technical Details

### MP3 Encoding

- **Codec**: MP3 Layer III
- **Bitrates**: 128, 192, 256, 320 kbps
- **Sample rate**: Preserves source (typically 44.1kHz or 48kHz)
- **Channels**: Preserves source (mono, stereo, or multichannel downmix)

### Quality vs Size

| Bitrate | Quality | Approximate Size (1 hour) |
|---------|---------|---------------------------|
| 128 kbps | Web/Streaming | 54 MB |
| 192 kbps | Standard | 81 MB |
| 256 kbps | High | 108 MB |
| 320 kbps | Maximum | 144 MB |

## Best Practices

1. **Match distribution** - Choose bitrate based on target platform
2. **Preserve metadata** - Ensure ID3 tags contain project info
3. **Test quality** - Listen to critical audio at target bitrate
4. **Backup original** - Always keep source video intact

## Use Cases

### Podcast Distribution
```bash
# Extract interview at podcast quality
./extract_audio_mp3.sh "interview_final.mp4" "podcast_episode.mp3" 192
```

### Social Media Audio
```bash
# Extract for audio-only platforms
./extract_audio_mp3.sh "promo.mp4" "audio_promo.mp3" 320
```

### Archive Storage
```bash
# Compact archival format
./extract_audio_mp3.sh "archival_footage.mp4" "archive_audio.mp3" 128
```

## Related Documentation

- [Extract PCM Audio](./EXTRACT_AUDIO_PCM.md)
- [Encode ALAC Audio](./ENCODE_AUDIO_ALAC.md)
- [Convert Multichannel to Stereo](./CONVERT_MULTICHANNEL_TO_STEREO.md)
