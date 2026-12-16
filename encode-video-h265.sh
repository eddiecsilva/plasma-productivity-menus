#!/bin/bash

# Com vários arquivos e GNU Parallel instalado, processa 2 por vez.
if [ "$#" -gt 1 ] && command -v parallel >/dev/null 2>&1; then
  printf '%s\0' "$@" | parallel -0 -k --bar -j 2 "$0" {}
  exit
fi

for f in "$@"; do
  ext="${f##*.}"
  echo "🔄 Recodificando vídeo para H265 (CUDA): $f"
  ffmpeg -y -hide_banner -hwaccel cuda -i "$f" -map 0 -c:v hevc_nvenc -preset slow -b:v 20M -maxrate 20M -bufsize 40M -color_primaries 1 -color_trc 1 -colorspace 1 -c:a aac -movflags +faststart "${f%.*}-h265.$ext" && echo "✅ Finalizado: ${f%.*}-h265.$ext" || { echo "❌ ERRO: $f"; exit 1; }
  echo
done
