# Codificar vídeo para H.265 (CUDA)

**Script:** `encode-video-h265.sh` · **Menu:** Creator Toolkit → Codificar vídeo para H265 (CUDA)

Recodifica o vídeo com o encoder NVENC (`hevc_nvenc`), com decodificação por CUDA.

## Requisitos

- GPU NVIDIA com NVENC e drivers instalados.
- FFmpeg com `hevc_nvenc`: `ffmpeg -hide_banner -encoders | grep hevc_nvenc`

## Parâmetros usados

- `-c:v hevc_nvenc -preset slow`
- Taxa-alvo 20 Mb/s (`-b:v 20M`, `-maxrate 20M`, `-bufsize 40M`)
- Áudio em AAC; `-movflags +faststart`

## Uso e saída

- **Menu** ou `./encode-video-h265.sh video.mp4`
- `<nome>-h265.<extensão>` na mesma pasta; sobrescreve se já existir.
- Com vários arquivos e GNU Parallel instalado, processa 2 por vez.
