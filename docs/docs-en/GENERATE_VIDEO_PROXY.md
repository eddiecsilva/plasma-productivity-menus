# Video Proxy Generation

Script to create low-resolution proxy files for smooth editing.

---

## 📌 Overview

**What it does:** Creates copies of video with reduced resolution for fluid editing in post-production software.

**When to use:**
- 4K/8K videos that freeze the editing software
- RAW footage files (Arri, RED, Alexa)
- Workflows with multiple long clips
- Computers with limited RAM

**Benefits:**
- 10-50x lower RAM usage
- 5-10x faster editing
- Less system heating

---

## 🚀 Basic Usage

### Via Dolphin (Recommended)

1. Select one or more video files
2. Right-click → **Creator Toolkit** → **Generate Video Proxy**
3. Wait for completion

### Via Terminal

```bash
# Generate proxy for a single file
./generate-video-proxy.sh video_4k.mp4

# Generate multiple proxies
./generate-video-proxy.sh take1.mp4 take2.mov take3.mkv
```

**Output:** `video_720p.mp4` (reduced resolution)

---

## ⚙️ Default Settings

### Resolution

| Input | Proxy | Reduction |
|-------|-------|-----------|
| 4K (3840×2160) | 1080p (1920×1080) | 4x smaller |
| 4K (3840×2160) | 720p (1280×720) | 16x smaller |
| 8K (7680×4320) | 4K (3840×2160) | 4x smaller |
| 1080p (1920×1080) | 720p (1280×720) | 4x smaller |

### Frame Rate

| Input | Proxy |
|-------|-------|
| 60fps | 30fps |
| 50fps | 25fps |
| 30fps | 30fps |
| 24fps | 24fps |

### Codec

- **Format:** MP4
- **Codec:** H.264 (maximum compatibility)
- **Bitrate:** 10Mbps (default)
- **Audio:** AAC 128kbps

---

## 🔧 Customization

### Adjust Resolution

Edit `generate-video-proxy.sh`:

```bash
# Maximum proxy resolution
MAX_WIDTH=1920  # 1080p
MAX_HEIGHT=1080

# Or 720p
MAX_WIDTH=1280
MAX_HEIGHT=720
```

### Adjust Bitrate

```bash
# Higher quality
-c:v libx264 -crf 20

# More compact
-c:v libx264 -crf 28
```

### Force Frame Rate

```bash
# No FPS reduction
-r:v 0

# Force 30fps regardless
-r:v 30
```

### Custom Output Folder

```bash
# Default: original video folder
# Customized:
mkdir -p "$PROXY_FOLDER"
```

---

## 📊 Reduction Examples

### 4K 60fps → 1080p 30fps

| Parameter | Original | Proxy | Reduction |
|-----------|----------|-------|-----------|
| Resolution | 3840×2160 | 1920×1080 | 4x |
| FPS | 60 | 30 | 2x |
| Bitrate | 100Mbps | 10Mbps | 10x |
| **Total** | | | **80x smaller** |

### 8K RAW → 4K Proxy

| Parameter | Original (RED) | Proxy (MP4) | Reduction |
|-----------|----------------|-------------|-----------|
| Resolution | 8192×4320 | 3840×2160 | 4x |
| Format | RAW (32bit) | H.264 (8bit) | 32x |
| **Total** | | | **128x smaller** |

---

## 🔄 Common Workflows

### Workflow 1: 4K Documentary

```bash
# 1. Import 4K into editing software
# 2. Generate 720p proxies
./generate-video-proxy-parallel.sh *.mp4

# 3. Edit with proxies (1080 RAM → 180 RAM)

# 4. Export final 4K (rendering)
```

### Workflow 2: Product Recording

```bash
# 1. Generate 720p proxy (fast editing)
./generate-video-proxy.sh product_4k.mp4

# 2. Edit in 1080p

# 3. Render final 4K
./encode-video-h265.sh product_final.mp4
```

### Workflow 3: Multiple Takes

```bash
# 1. Generate proxy for all takes
./generate-video-proxy-parallel.sh take_*.mp4

# 2. Select takes in editor
# 3. Generate new proxy from edited sequence
./generate-video-proxy.sh edited_sequence.mp4

# 4. Render final
```

---

## ⚠️ Considerations

### When NOT to Use Proxies

❌ **Do not use when:**
- Videos already 720p or lower
- System with 32GB+ RAM
- Software with hardware acceleration
- Final recording (mastering)
- Very fast motion (action, sports)

### Quality Loss

**Proxy → Rendering:**
- Proxy 720p → Final 4K: **No loss** (rendering uses original)
- Proxy → Direct export: **Quality loss**

**Always render from the original, not the proxy!**

---

## 🐛 Troubleshooting

### Proxy file won't open in editor

**Cause:** Incompatible codec

**Solution:**
```bash
# Check codec
ffprobe proxy.mp4 | grep codec

# Convert to editor format
ffmpeg -i proxy.mp4 -c:v libx264 -crf 23 proxy_v2.mp4
```

### Proxy is too slow

**Cause:** High bitrate or inadequate resolution

**Solution:**
```bash
# Reduce bitrate
-c:v libx264 -crf 28

# Or reduce resolution
-scale 1280:720
```

### Multiple proxies fail

**Cause:** Insufficient memory

**Solution:**
```bash
# Reduce parallelism
# From: -j 4
# To: -j 1 or -j 2
```

---

## 📝 Dolphin Usage Example

1. **Select 5 videos 4K** (30GB total)
2. **Right-click** → **Creator Toolkit**
3. Choose **Generate Video Proxy**
4. **Wait** (5-10 minutes)

**Result:**
- 5 files 720p (800MB total)
- 39x smaller storage
- 40x less RAM usage

---

## 📚 References

- [Proxy Workflow Best Practices](https://www.blackmagicdesign.com/support/articles/10661)
- [DaVinci Resolve Proxy Guide](https://www.blackmagicdesign.com/support/articles/10952)
- [Premiere Pro Proxies](https://helpx.adobe.com/premiere-pro/using/creating-and-managing-proxies.html)

---

## 🔄 Versions

### v1.0 (Current)
- 720p/1080p proxy generation
- Automatic parallelism
- Automatic resolution detection

### Roadmap
- [ ] Quality presets (low, medium, high)
- [ ] Audio proxy (downsample)
- [ ] Metadata proxy (timecode, take info)
- [ ] Auto-removal of old proxies

---

*Last updated: 2026-09-29*
