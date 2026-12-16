# Encode video to H.265 (CUDA)

**Script:** `encode-video-h265.sh` · **Menu:** Creator Toolkit → Encode Video to H265 (CUDA)

Re-encodes the video with the NVIDIA NVENC encoder (`hevc_nvenc`), using CUDA decoding.

## Requirements

- NVIDIA GPU with NVENC and installed drivers.
- FFmpeg with `hevc_nvenc`: `ffmpeg -hide_banner -encoders | grep hevc_nvenc`

## Settings used

- `-c:v hevc_nvenc -preset slow`
- Target bitrate 20 Mb/s (`-b:v 20M`, `-maxrate 20M`, `-bufsize 40M`)
- Audio in AAC; `-movflags +faststart`

## Usage and output

- **Menu** or `./encode-video-h265.sh video.mp4`
- `<name>-h265.<extension>` in the same folder; overwritten if it already exists.
- With several files and GNU Parallel installed, two files are processed at a time.
