# Encode audio to ALAC (lossless)

**Script:** `encode-audio-alac.sh` · **Menu:** Creator Toolkit → Encode Audio to ALAC (Lossless)

Converts the audio track to Apple Lossless (ALAC). The video is copied without re-encoding.

## Usage

- **Menu:** select one or more videos.
- **Terminal:** `./encode-audio-alac.sh video.mov`

## Output

- `<name>-alac.<extension>` in the same folder; overwritten if it already exists.
- With several files and GNU Parallel installed, two files are processed at a time. Without `parallel`, files are processed in sequence.
