# Plasma Productivity Menus — documentation (EN)

Context menu actions for **Dolphin** (KDE Plasma) for video, audio and image work. Each action is a `.desktop` file plus a script.

Português: [README.pt.md](../docs-pt/README.pt.md)

## Actions

| Menu action | Script | Docs |
| --- | --- | --- |
| Mix multichannel audio to stereo | `convert-multichannel-to-stereo.sh` | [CONVERT_MULTICHANNEL_TO_STEREO.md](CONVERT_MULTICHANNEL_TO_STEREO.md) |
| Convert PNG to optimized JPEG | `convert-png-to-jpeg-optimized.sh` | [CONVERT_PNG_TO_JPEG_OPTIMIZED.md](CONVERT_PNG_TO_JPEG_OPTIMIZED.md) |
| Create project structure | `create-project-structure.sh` | [CREATE_PROJECT_STRUCTURE.md](CREATE_PROJECT_STRUCTURE.md) |
| Encode audio to ALAC | `encode-audio-alac.sh` | [ENCODE_AUDIO_ALAC.md](ENCODE_AUDIO_ALAC.md) |
| Encode video to H.265 (CUDA) | `encode-video-h265.sh` | [ENCODE_VIDEO_H265.md](ENCODE_VIDEO_H265.md) |
| Export frames (PNG, one every 2 s) | `export-focus-frames.sh` | [EXPORT_FOCUS_FRAMES.md](EXPORT_FOCUS_FRAMES.md) |
| Extract audio to MP3 | `extract-audio-mp3.sh` | [EXTRACT_AUDIO_MP3.md](EXTRACT_AUDIO_MP3.md) |
| Extract audio to PCM | `extract-audio-pcm.sh` | [EXTRACT_AUDIO_PCM.md](EXTRACT_AUDIO_PCM.md) |
| Generate light video proxy | `generate-video-proxy.sh` | [GENERATE_VIDEO_PROXY.md](GENERATE_VIDEO_PROXY.md) |
| Remove audio tracks | `remove-audio-tracks.sh` | [REMOVE_AUDIO_TRACKS.md](REMOVE_AUDIO_TRACKS.md) |

Each video action that works on several files uses GNU Parallel when it is installed.

## Installation

See the [main README](../../README.md#instalação).
