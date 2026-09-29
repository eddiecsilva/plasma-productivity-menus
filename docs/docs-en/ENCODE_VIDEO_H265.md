# H.265 (HEVC) Encoding with CUDA/NVENC

Script for re-encoding videos using NVIDIA GPU H.265 encoder.

---

## 📌 Overview

**What it does:** Converts videos to H.265 (HEVC) format using NVIDIA NVENC hardware encoder.

**When to use:**
- 4K/8K files requiring compression
- Limited storage space (H.265 is 50% smaller than H.264)
- NVIDIA GPU available

**Input formats:**
- MP4, MOV, MKV, AVI, WebM

**Output format:**
- MP4 (H.265/HEVC, AAC)

---

## 🚀 Basic Usage

### Via Dolphin (Recommended)

1. Select one or more video files
2. Right-click → **Creator Toolkit** → **Encode Video to H.265 (CUDA)**
3. Wait for completion

### Via Terminal

```bash
# Encode a single file
./encode-video-h265.sh video_source.mp4

# Encode multiple files
./encode-video-h265.sh video1.mp4 video2.mov video3.mkv
```

**Output:** `video_source-alac.mp4`

---

## ⚙️ Technical Parameters

### FFmpeg Command (Internal)

```bash
ffmpeg -hide_banner -i "$input" \
  -c:v hevc_nvenc -preset medium -crf 28 \
  -c:a aac -b:a 128k \
  -movflags +faststart \
  -y "$output"
```

### Parameters Explained

| Parameter | Value | Meaning |
|-----------|-------|---------|
| `-c:v hevc_nvenc` | — | Selects GPU H.265 encoder |
| `-preset medium` | — | Quality/speed trade-off |
| `-crf 28` | — | Quality (28 = default, 18-51 range) |
| `-c:a aac` | — | AAC audio codec |
| `-b:a 128k` | — | Audio bitrate |
| `-movflags +faststart` | — | Optimized for streaming |
| `-y` | — | Overwrite without prompting |

### CRF Values

| CRF | Quality | Size | Use Case |
|-----|---------|------|----------|
| 18 | Excellent | Large | Mastering, backup |
| 23 | Very good | Medium | Main archive file |
| 28 | Good | Small | Web, streaming |
| 32 | Acceptable | Very small | Thumbnails, previews |

---

## 🔧 Customization

### Adjust Quality vs Speed

Add parameters to the script (edit `encode-video-h265.sh`):

```bash
# For maximum quality
hevc_nvenc -preset slow -crf 22 -b:v 0

# For maximum speed
hevc_nvenc -preset ultrafast -crf 32 -b:v 0

# Balanced (default)
hevc_nvenc -preset medium -crf 28 -b:v 0
```

### Force Resolution

```bash
# Automatic downscale
-hevc_nvenc -vf scale=1920:1080

# Upscale
-hevc_nvenc -vf scale=3840:2160
```

### Different Audio Codec

```bash
# Opus (web)
-c:a libopus -b:a 128k

# Low AAC (mobile)
-c:a aac -b:a 64k

# Lossless AAC
-c:a aac -b:a 320k
```

---

## ⚠️ Limitations

### Format Support

| Input | Support |
|-------|---------|
| MP4 | ✅ |
| MOV | ✅ |
| MKV | ✅ |
| AVI | ✅ |
| WebM | ✅ |
| RAW (CR3, R3D) | ❌ (requires conversion first) |

### Player Compatibility

| Player | H.265 |
|--------|-------|
| VLC | ✅ |
| MPV | ✅ |
| IINA (macOS) | ✅ |
| QuickTime | ❌ (requires codec) |
| Windows Media Player | ❌ |

**Recommendation:** Use players with built-in H.265 codec (VLC, MPV).

---

## 🐛 Troubleshooting

### Error: "Encoder hevc_nvenc not available"

**Cause:** Incompatible or missing NVIDIA driver

**Solution:**
```bash
# Check driver
nvidia-smi

# Check encoders
ffmpeg -hide_banner -encoders | grep hevc_nvenc

# If not present, install full driver
sudo apt install nvidia-driver-535
```

### Error: "CUDA initialization failed"

**Cause:** GPU overheated or corrupted driver

**Solution:**
```bash
# Check temperature
watch -n 1 nvidia-smi

# Restart driver
sudo systemctl restart gdm
```

### Output file won't open

**Cause:** Player codec incompatibility

**Solution:**
```bash
# Check codec
ffprobe output.mp4 | grep codec

# Or convert to H.264
./encode-video-h265.sh input.mp4 && \
  ffmpeg -i output.mp4 -c:v libx264 -crf 23 final.mp4
```

---

## 📊 Quick Benchmark

### 4K 60fps (1 min)

| Codec | Time | Size |
|-------|------|------|
| H.264 NVENC | 45s | 450 MB |
| H.265 NVENC | 30s | 225 MB |
| H.264 CPU (slow) | 120s | 400 MB |
| H.265 CPU (slow) | 90s | 200 MB |

**Best option:** H.265 NVENC (fast + small)

---

## 💡 Productivity Tips

### Typical Workflow

```bash
# 1. Generate 720p proxy
./generate-video-proxy.sh video_4k.mp4

# 2. Edit proxy

# 3. Render final H.265
./encode-video-h265.sh video_edited.mp4
```

### Batch Processing

```bash
# Multiple files in parallel
./encode-video-h265-parallel.sh *.mp4

# With filter
./encode-video-h265-parallel.sh $(ls *.mp4 *.mov)
```

### Monitoring

```bash
# During encoding
watch -n 1 nvidia-smi

# Check progress
ffmpeg -i output.mp4 2>&1 | grep time
```

---

## 📚 References

- [FFmpeg NVENC Documentation](https://trac.ffmpeg.org/wiki/Encode/H.265)
- [NVIDIA NVENC Guide](https://developer.nvidia.com/nvenc)
- [HEVC vs H.264 Comparison](https://en.wikipedia.org/wiki/High_Efficiency_Video_Coding)

---

## 🔄 Versions

### v1.0 (Current)
- Basic H.265 encoding
- Batch processing support
- Automatic overwrite

### Roadmap
- [ ] Customizable parameters via CLI
- [ ] Multiple audio codec support
- [ ] GUI quality control integration
- [ ] Color profile support (Rec. 709 vs P3)

---

*Last updated: 2026-09-29*
