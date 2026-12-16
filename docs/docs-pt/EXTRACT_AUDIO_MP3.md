# Extrair áudio para MP3

**Script:** `extract-audio-mp3.sh` · **Menu:** Creator Toolkit → Extrair áudio para MP3

Extrai a trilha de áudio de um vídeo em MP3 a 320 kb/s (LAME).

## Uso

- **Menu:** selecione um ou mais vídeos.
- **Terminal:** `./extract-audio-mp3.sh video.mp4`

## Saída

- `<nome>-converted.mp3` na mesma pasta.
- Processa vários arquivos em paralelo, usando todos os núcleos (`nproc`).
