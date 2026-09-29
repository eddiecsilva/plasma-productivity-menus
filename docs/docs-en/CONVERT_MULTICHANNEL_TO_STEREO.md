# Convert Multichannel Audio to Stereo

<!-- CHANGELOG: v1.3.4 - Added documentation -->

## Purpose

Convert multichannel audio (5.1, 7.1, etc.) to stereo while preserving spatial information and optimizing for consumer playback.

## Workflow Context

Used in post-production workflows to deliver stereo versions of mixed projects for:
- Client presentations and reviews
- Social media distribution
- Platforms that don't support multichannel audio

## Script

```bash
#!/bin/bash
# Convert multichannel audio to stereo
# Usage: ./convert_multichannel_to_stereo.sh <input> <output>
```

## Parameters

| Parameter | Type | Required | Description |
|-----------|------|----------|-------------|
| `<input>` | string | Yes | Path to multichannel audio file (e.g., .wav, .flac) |
| `<output>` | string | Yes | Path for stereo output file (e.g., .wav, .mp3) |

## Example Usage

```bash
# Convert 5.1 WAV to stereo WAV
./convert_multichannel_to_stereo.sh "project_final_51.wav" "project_final_stereo.wav"

# Convert 7.1 FLAC to stereo MP3 (192kbps)
./convert_multichannel_to_stereo.sh "master_71.flac" "client_review.mp3"
```

## What It Does

1. **Detects input channels** - Automatically detects channel count (5.1, 7.1, etc.)
2. **Applies downmix strategy** - Uses industry-standard downmix (LFE to L, center to L+R, surround to L+R)
3. **Preserves dynamics** - Maintains dynamic range and prevents clipping
4. **Optimizes output** - Applies appropriate bit depth and sample rate

## Technical Details

### Downmix Strategy

```
LFE → Left
Center → Left + Right (50% each)
Front L/R → Left + Right (50% each)
Surround L/R → Left + Right (25% each)
```

### Output Options

- **Waveform (WAV)**: Lossless, preserves full quality
- **MP3**: Compressed, configurable bitrate (128-320 kbps)

## Best Practices

1. **Keep original** - Always preserve the multichannel master
2. **Verify output** - Listen to stereo version before delivery
3. **Match sample rate** - Ensure output matches target platform requirements

## Related Documentation

- [Extract PCM Audio](./EXTRACT_AUDIO_PCM.md)
- [Extract MP3 Audio](./EXTRACT_AUDIO_MP3.md)
- [Encode ALAC Audio](./ENCODE_AUDIO_ALAC.md)
