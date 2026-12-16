# Generate light video proxy

**Script:** `generate-video-proxy.sh` · **Menu:** Creator Toolkit → Generate light video proxy

Generates a lightweight H.264 file (NVENC) for editing.

## Resolution rules

- Video 4K or larger (width ≥ 3840 or height ≥ 2160): scaled to 1920×1080.
- Smaller video: original resolution kept.
- Quality: `h264_nvenc`, preset `fast`, `-cq 28`; audio in ALAC.

## Requirements

- NVIDIA GPU with NVENC, `ffmpeg` and `ffprobe`.

## Usage and output

- **Menu** or `./generate-video-proxy.sh video_4k.mp4`
- `proxy/<name>-proxy.<extension>`, created next to the video.
- With several files and GNU Parallel installed, two files are processed at a time.
