# Extract audio to MP3

**Script:** `extract-audio-mp3.sh` · **Menu:** Creator Toolkit → Extract audio to MP3

Extracts a video's audio track to MP3 at 320 kb/s (LAME).

## Usage

- **Menu:** select one or more videos.
- **Terminal:** `./extract-audio-mp3.sh video.mp4`

## Output

- `<name>-converted.mp3` in the same folder.
- Several files are processed in parallel, using all CPU cores (`nproc`).
