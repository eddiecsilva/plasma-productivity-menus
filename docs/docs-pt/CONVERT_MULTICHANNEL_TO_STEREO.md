# Mixar áudio multicanal em estéreo

**Script:** `convert-multichannel-to-stereo.sh` · **Menu:** Creator Toolkit → Converter áudio multicanal para estéreo

Mixa todas as trilhas de áudio de um vídeo em uma única trilha estéreo, normalizada em loudness (EBU R128: I=-16, TP=-1.5, LRA=11).

## Uso

- **Menu:** clique com o botão direito em um vídeo.
- **Terminal:** `./convert-multichannel-to-stereo.sh video.mp4` (um arquivo por vez).

## Saída

- `video_mixed.mp4` na mesma pasta do original.
- Vídeo copiado sem recodificar; áudio em AAC 192 kb/s.
- Se o arquivo tiver uma trilha ou menos, nada é feito e um aviso aparece (via `kdialog`).
