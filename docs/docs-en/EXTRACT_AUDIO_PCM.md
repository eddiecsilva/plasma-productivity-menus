# Extract Audio as PCM

<!-- CHANGELOG: v1.3.4 - Added documentation -->

## Purpose

Extract raw, uncompressed audio from video files in Pulse Code Modulation (PCM) format for maximum quality and flexibility.

## Workflow Context

Used for:
- Professional audio post-production
- Archival master preservation
- Audio restoration workflows
- Further audio processing

## Script

```bash
#!/bin/bash
# Extract raw PCM audio from video
# Usage: ./extract_audio_pcm.sh <input> <output> [sample_rate] [bit_depth]
```

## Parameters

| Parameter | Type | Required | Description |
|-----------|------|----------|-------------|
| `<input>` | string | Yes | Path to video file |
| `<output>` | string | Yes | Output WAV file path |
| `[sample_rate]` | integer | No | Sample rate (default: 48000, options: 44100, 48000, 96000, 192000) |
| `[bit_depth]` | integer | No | Bit depth (default: 24, options: 16, 24, 32) |

## Example Usage

```bash
# Standard broadcast quality
./extract_audio_pcm.sh "show_final.mp4" "audio_master.wav" 48000 24

# High-end production
./extract_audio_pcm.sh "film_final.mov" "film_audio.wav" 96000 32

# Standard CD quality
./extract_audio_pcm.sh "music_video.mp4" "music.wav" 44100 16
```

## What It Does

1. **Extracts audio stream** - Retrieves audio from video container
2. **Converts to PCM** - Outputs raw, uncompressed audio
3. **Configures audio specs** - Sets sample rate and bit depth
4. **Preserves channels** - Maintains original channel configuration

## Technical Details

### PCM Format

- **Codec**: Uncompressed PCM (Waveform Audio File Format - WAV)
- **Sample Rates**: 44.1kHz, 48kHz, 96kHz, 192kHz
- **Bit Depths**: 16-bit, 24-bit, 32-bit
- **Channels**: Mono, Stereo, or Multichannel (preserved)

### Quality Comparison

| Format | Sample Rate | Bit Depth | File Size (1 hour stereo) |
|--------|-------------|-----------|---------------------------|
| MP3 320kbps | 44.1kHz | N/A (lossy) | 144 MB |
| FLAC 24-bit | 48kHz | 24-bit | 144 MB |
| WAV 16-bit | 44.1kHz | 16-bit | 593 MB |
| WAV 24-bit | 48kHz | 24-bit | 889 MB |
| WAV 32-bit | 96kHz | 32-bit | 1.78 GB |

## Best Practices

1. **Use for masters** - PCM for final masters and archives
2. **Match production spec** - Align with broadcast or delivery standards
3. **Consider storage** - PCM files are 4-10x larger than compressed formats
4. **Backup regularly** - Large files require robust backup strategy

## Use Cases

### Broadcast Master
```bash
# Extract for broadcast delivery
./extract_audio_pcm.sh "show_final.mp4" "broadcast_master.wav" 48000 24
```

### Film Post-Production
```bash
# High-resolution for mixing
./extract_audio_pcm.sh "film_final.mov" "mix_master.wav" 96000 32
```

### Audio Restoration
```bash
# Clean extraction for processing
./extract_audio_pcm.sh "old_footage.mp4" "restoration_source.wav" 44100 16
```

## Related Documentation

- [Extract MP3 Audio](./EXTRACT_AUDIO_MP3.md)
- [Encode ALAC Audio](./ENCODE_AUDIO_ALAC.md)
- [Convert Multichannel to Stereo](./CONVERT_MULTICHANNEL_TO_STEREO.md)
