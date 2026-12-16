#!/bin/bash

# Com vários arquivos e GNU Parallel instalado, processa 2 por vez.
if [ "$#" -gt 1 ] && command -v parallel >/dev/null 2>&1; then
  printf '%s\0' "$@" | parallel -0 -k --bar -j 2 "$0" {}
  exit
fi

for f in "$@"; do
  ext="${f##*.}"
  echo "🔄 Recodificando áudio para ALAC: $f"
  ffmpeg -y -hide_banner -i "$f" -map 0 -c:v copy -c:a alac -movflags +faststart "${f%.*}-alac.$ext" && echo "✅ Finalizado: ${f%.*}-alac.$ext" || { echo "❌ ERRO: $f"; exit 1; }
  echo
done
