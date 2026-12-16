# Mix multichannel audio to stereo

**Script:** `convert-multichannel-to-stereo.sh` · **Menu:** Creator Toolkit → Convert multichannel audio to stereo

Mixes every audio track of a video into one stereo track, loudness-normalized (EBU R128: I=-16, TP=-1.5, LRA=11).

## Usage

- **Menu:** right-click a video.
- **Terminal:** `./convert-multichannel-to-stereo.sh video.mp4` (one file at a time).

## Output

- `video_mixed.mp4` in the same folder as the original.
- Video is copied without re-encoding; audio is AAC at 192 kb/s.
- If the file has one audio track or none, nothing is done and a notice is shown (via `kdialog`).
