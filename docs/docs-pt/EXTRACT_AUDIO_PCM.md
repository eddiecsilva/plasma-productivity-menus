# Extrair áudio para PCM (24 bits)

**Script:** `extract-audio-pcm.sh` · **Menu:** Creator Toolkit → Extrair áudio para PCM

Extrai a trilha de áudio de um vídeo em PCM 24 bits (`pcm_s24le`), sem compressão.

## Uso

- **Menu:** selecione um ou mais vídeos.
- **Terminal:** `./extract-audio-pcm.sh video.mp4`

## Saída

- `<nome>-converted.wav` na mesma pasta.
- Processa vários arquivos em paralelo, usando todos os núcleos (`nproc`).
