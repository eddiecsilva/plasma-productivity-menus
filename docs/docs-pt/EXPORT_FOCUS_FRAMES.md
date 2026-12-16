# Exportar frames (PNG, 1 a cada 2 s)

**Script:** `export-focus-frames.sh` · **Menu:** Creator Toolkit → Exportar frames (PNG / 2s)

Extrai um quadro a cada 2 segundos do vídeo, como PNG.

## Uso

- **Menu:** selecione um vídeo.
- **Terminal:** `./export-focus-frames.sh video.mp4`

## Saída

- Pasta `exports/` ao lado do vídeo, com arquivos `<nome>_frame_000001.png`, `<nome>_frame_000002.png`, e assim por diante.
- Não há seleção de quadros nem opções de intervalo ou de início/fim.
