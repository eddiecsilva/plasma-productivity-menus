# Extract audio to PCM (24-bit)

**Script:** `extract-audio-pcm.sh` · **Menu:** Creator Toolkit → Extract audio to PCM

Extracts a video's audio track to 24-bit PCM (`pcm_s24le`), uncompressed.

## Usage

- **Menu:** select one or more videos.
- **Terminal:** `./extract-audio-pcm.sh video.mp4`

## Output

- `<name>-converted.wav` in the same folder.
- Several files are processed in parallel, using all CPU cores (`nproc`).
