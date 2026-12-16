# Codificar áudio para ALAC (sem perdas)

**Script:** `encode-audio-alac.sh` · **Menu:** Creator Toolkit → Codificar áudio para ALAC (sem perdas)

Converte a trilha de áudio para Apple Lossless (ALAC). O vídeo é copiado sem recodificação.

## Uso

- **Menu:** selecione um ou mais vídeos.
- **Terminal:** `./encode-audio-alac.sh video.mov`

## Saída

- `<nome>-alac.<extensão>` na mesma pasta; sobrescreve se já existir.
- Com vários arquivos e GNU Parallel instalado, processa 2 por vez. Sem `parallel`, processa em sequência.
