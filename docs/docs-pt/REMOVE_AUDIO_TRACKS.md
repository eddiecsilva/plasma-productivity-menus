# Remover faixas de áudio

**Script:** `remove-audio-tracks.sh` · **Menu:** Creator Toolkit → Remover faixas de áudio

Gera uma cópia do vídeo sem nenhuma trilha de áudio. Vídeo e legendas são copiados sem recodificar.

## Uso

- **Menu:** selecione um ou mais vídeos.
- **Terminal:** `./remove-audio-tracks.sh video.mp4`

## Saída

- `sem-audio/<nome>-sem-audio.<extensão>`, criada ao lado de cada arquivo de entrada.
- Se a operação falhar, imprime `❌ ERRO na operação`.
