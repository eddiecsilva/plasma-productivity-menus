# Plasma Productivity Menus — documentação (PT)

Ações de menu de contexto para o **Dolphin** (KDE Plasma) para trabalho com vídeo, áudio e imagem. Cada ação é um arquivo `.desktop` mais um script.

English: [README.md](../docs-en/README.md)

## Ações

| Ação no menu | Script | Documentação |
| --- | --- | --- |
| Mixar áudio multicanal em estéreo | `convert-multichannel-to-stereo.sh` | [CONVERT_MULTICHANNEL_TO_STEREO.md](CONVERT_MULTICHANNEL_TO_STEREO.md) |
| Converter PNG em JPEG otimizado | `convert-png-to-jpeg-optimized.sh` | [CONVERT_PNG_TO_JPEG_OPTIMIZED.md](CONVERT_PNG_TO_JPEG_OPTIMIZED.md) |
| Criar estrutura de projeto | `create-project-structure.sh` | [CREATE_PROJECT_STRUCTURE.md](CREATE_PROJECT_STRUCTURE.md) |
| Codificar áudio para ALAC | `encode-audio-alac.sh` | [ENCODE_AUDIO_ALAC.md](ENCODE_AUDIO_ALAC.md) |
| Codificar vídeo para H.265 (CUDA) | `encode-video-h265.sh` | [ENCODE_VIDEO_H265.md](ENCODE_VIDEO_H265.md) |
| Exportar frames (PNG, 1 a cada 2 s) | `export-focus-frames.sh` | [EXPORT_FOCUS_FRAMES.md](EXPORT_FOCUS_FRAMES.md) |
| Extrair áudio para MP3 | `extract-audio-mp3.sh` | [EXTRACT_AUDIO_MP3.md](EXTRACT_AUDIO_MP3.md) |
| Extrair áudio para PCM | `extract-audio-pcm.sh` | [EXTRACT_AUDIO_PCM.md](EXTRACT_AUDIO_PCM.md) |
| Gerar proxy de vídeo leve | `generate-video-proxy.sh` | [GENERATE_VIDEO_PROXY.md](GENERATE_VIDEO_PROXY.md) |
| Remover faixas de áudio | `remove-audio-tracks.sh` | [REMOVE_AUDIO_TRACKS.md](REMOVE_AUDIO_TRACKS.md) |

As ações de vídeo que aceitam vários arquivos usam GNU Parallel quando ele está instalado.

## Instalação

Veja o [README principal](../../README.md#instalação).
