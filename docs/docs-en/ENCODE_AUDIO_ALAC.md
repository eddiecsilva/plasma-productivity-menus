# Encode Audio as ALAC

<!-- CHANGELOG: v1.3.4 - Added documentation -->

## Purpose

Encode audio files in Apple Lossless Audio Codec (ALAC) format for lossless compression with Apple ecosystem compatibility.

## Workflow Context

Used for:
- Apple device delivery (macOS, iOS, Apple TV)
- iTunes/Apple Music projects
- Lossless archival with reduced storage
- Audiophile delivery

## Script

```bash
#!/bin/bash
# Encode audio to ALAC format
# Usage: ./encode_audio_alac.sh <input> <output> [bit_depth]
```

## Parameters

| Parameter | Type | Required | Description |
|-----------|------|----------|-------------|
| `<input>` | string | Yes | Input audio file (WAV, FLAC, MP3, etc.) |
| `<output>` | string | Yes | Output ALAC file path (.m4a extension) |
| `[bit_depth]` | integer | No | Bit depth (default: 24, options: 16, 24, 32) |

## Example Usage

```bash
# Encode WAV to ALAC (default 24-bit)
./encode_audio_alac.sh "master.wav" "master.m4a"

# Encode FLAC to ALAC
./encode_audio_alac.sh "source.flac" "for_apple.m4a"

# Encode with 16-bit depth
./encode_audio_alac.sh "16bit.wav" "low_bit.m4a" 16
```

## What It Does

1. **Analyzes input** - Detects input format and audio specs
2. **Encodes to ALAC** - Lossless compression using Apple codec
3. **Preserves quality** - Zero quality loss from original
4. **Optimizes size** - Typically 30-50% smaller than WAV

## Technical Details

### ALAC Format

- **Codec**: Apple Lossless Audio Codec (m4a container)
- **Compression**: Lossless (perfect reconstruction)
- **Bit Depths**: 16-bit, 24-bit, 32-bit
- **Sample Rates**: 44.1kHz - 192kHz
- **Channels**: Mono, Stereo, or Multichannel

### Size Reduction

| Input Format | Sample Rate | Bit Depth | ALAC Size | Reduction |
|--------------|-------------|-----------|-----------|-----------|
| WAV | 44.1kHz | 16-bit | ~593 MB | N/A |
| WAV | 48kHz | 24-bit | ~889 MB | ~33% |
| FLAC | 48kHz | 24-bit | ~850 MB | ~5% |
| MP3 320kbps | 44.1kHz | N/A | ~144 MB | N/A |

## Best Practices

1. **Use for Apple delivery** - Ideal for macOS/iOS distribution
2. **Keep 24-bit for masters** - Maximum quality for professional use
3. **Consider source format** - FLAC input yields best ALAC compression
4. **Verify compatibility** - Test on target devices before delivery

## Use Cases

### Apple Device Delivery
```bash
# Prepare for Apple TV/iOS
./encode_audio_alac.sh "master_24bit.wav" "apple_device.m4a" 24
```

### iTunes Project
```bash
# Encode for iTunes library
./encode_audio_alac.sh "album.wav" "iTunes_album.m4a"
```

### Lossless Archive
```bash
# Compact archival format
./encode_audio_alac.sh "session.wav" "archive.m4a"
```

## Related Documentation

- [Extract PCM Audio](./EXTRACT_AUDIO_PCM.md)
- [Extract MP3 Audio](./EXTRACT_AUDIO_MP3.md)
- [Convert Multichannel to Stereo](./CONVERT_MULTICHANNEL_TO_STEREO.md)
