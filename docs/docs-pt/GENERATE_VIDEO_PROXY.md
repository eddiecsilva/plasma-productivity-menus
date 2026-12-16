# Gerar proxy de vídeo leve

**Script:** `generate-video-proxy.sh` · **Menu:** Creator Toolkit → Gerar proxy de vídeo leve

Gera um arquivo leve para edição, em H.264 (NVENC).

## Regras de resolução

- Vídeo de 4K ou maior (largura ≥ 3840 ou altura ≥ 2160): redimensionado para 1920×1080.
- Vídeo menor: mantém a resolução original.
- Qualidade: `h264_nvenc`, preset `fast`, `-cq 28`; áudio em ALAC.

## Requisitos

- GPU NVIDIA com NVENC, `ffmpeg` e `ffprobe`.

## Uso e saída

- **Menu** ou `./generate-video-proxy.sh video_4k.mp4`
- `proxy/<nome>-proxy.<extensão>`, criada ao lado do vídeo.
- Com vários arquivos e GNU Parallel instalado, processa 2 por vez.
