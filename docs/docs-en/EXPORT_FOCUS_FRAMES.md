# Export frames (PNG, one every 2 s)

**Script:** `export-focus-frames.sh` · **Menu:** Creator Toolkit → Export frames (PNG / 2s)

Extracts one frame every 2 seconds from the video, as PNG.

## Usage

- **Menu:** select a video.
- **Terminal:** `./export-focus-frames.sh video.mp4`

## Output

- An `exports/` folder next to the video, with `<name>_frame_000001.png`, `<name>_frame_000002.png`, and so on.
- There is no frame selection and no interval, start or end options.
