# Extração e Conversão de Áudio para MP3

Script para extrair e converter áudio de vídeos para formato MP3 em alta qualidade (320 kbps).

---

## 📌 Visão Geral

**O que faz:** Extrai o áudio de arquivos de vídeo e converte para MP3 com bitrate máximo (320 kbps).

**Quando usar:**
- Arquivos para dispositivos MP3 players
- Compartilhamento fácil (formato universal)
- Arquivo de áudio separado para podcasts/rádios
- Compatibilidade com apps de música

**Formatos de entrada:**
- MP4, MOV, MKV, AVI, WebM, FLAC, WAV

**Formato de saída:**
- MP3 (320 kbps, CBR)

---

## 🚀 Uso Básico

### Via Dolphin (Recomendado)

1. Selecione um ou mais arquivos de vídeo/áudio
2. Clique direito → **Creator Toolkit** → **Extract Audio to MP3**
3. Aguarda conclusão

### Via Terminal

```bash
# Extrair um arquivo
./extract-audio-mp3.sh video_origem.mp4

# Extrair múltiplos arquivos
./extract-audio-mp3.sh video1.mp4 video2.mkv video3.avi
```

**Saída:** `video_origem-converted.mp3`

---

## ⚙️ Parâmetros Técnicos

### FFmpeg Command (Internal)

```bash
ffmpeg -hide_banner -i "$input" \
  -acodec libmp3lame \
  -b:a 320k \
  "${output}"
```

### Parâmetros Explicados

| Parâmetro | Valor | Significado |
|-----------|-------|-------------|
| `-hide_banner` | — | Esconde banner do FFmpeg |
| `-acodec libmp3lame` | — | Codec MP3 LAME (melhor qualidade) |
| `-b:a 320k` | — | Bitrate constante 320 kbps (máximo) |
| `-ac 2` | — | 2 canais estéreo (pode ser forçado) |

### Parâmetros Avançados (Opcionais)

```bash
# Qualidade máxima (VBR)
-b:a 320k -vbr 2 -vbrscale 3

# Preservar metadados
-id3v2_version 3 -id3v2_enc_padding 1

# Normalizar volume
-normal 1.0
```

### Características do MP3 LAME

| Característica | Valor |
|----------------|-------|
| Codec | LAME MP3 Encoder |
| Bitrate máximo | 320 kbps CBR |
| Qualidade | Alta (lossy) |
| Compatibilidade | Universal (todos os players) |
| Tamanho | ~10 MB/minuto (320kbps) |
| Monophonic | 64 kbps |
| Stereo | 192-320 kbps |

---

## 🔧 Customização

### Ajustar Bitrate

Edite o script para outros valores de bitrate:

```bash
# Qualidade máxima (padrão)
-b:a 320k

# Qualidade média
-b:a 192k

# Qualidade básica (móveis antigos)
-b:a 128k

# Mono (arquivos menores)
-b:a 64k -ac 1
```

### Preservar Metadados

Adicione parâmetros para manter ID3 tags:

```bash
ffmpeg -hide_banner -i "$input" \
  -acodec libmp3lame -b:a 320k \
  -id3v2_version 3 \
  -write_id3v2 1 \
  -metadata title="$TITLE" \
  -metadata artist="$ARTIST" \
  -metadata album="$ALBUM" \
  -metadata track="$TRACK" \
  -metadata genre="$GENRE" \
  -metadata comment="$COMMENT" \
  "${output}"
```

### Normalização de Volume

```bash
# Normalizar para 0 dB
-filter:a volumedetect
-filter:a volumed=1.0
```

### Extrair Apenas Áudio (sem re-encode)

```bash
# Se já for áudio
ffmpeg -hide_banner -i "$input" \
  -acodec copy \
  "${output}"
```

---

## ⚠️ Limitações

### Suporte a Formato

| Entrada | Suporte |
|---------|---------|
| MP4 | ✅ |
| MOV | ✅ |
| MKV | ✅ |
| AVI | ✅ |
| WebM | ✅ |
| FLAC | ✅ |
| WAV | ✅ |
| OGG | ✅ |
| AIFF | ✅ |

### Qualidade de Conversão

| Fonte | Perda de Qualidade |
|-------|-------------------|
| CD Quality (16-bit/44.1kHz) | Alta |
| High-Res (24-bit/96kHz) | Média |
| AAC (256kbps) | Baixa |
| MP3 (128kbps) → MP3 | Alta |
| Vorbis (192kbps) → MP3 | Média |

**Nota:** Conversão lossy para MP3 sempre causa perda de qualidade.

### Compatibilidade de Player

| Player | MP3 320kbps |
|--------|-------------|
| VLC | ✅ |
| MPV | ✅ |
| Windows Media Player | ✅ |
| macOS QuickTime | ✅ |
| iPhone/iPad | ✅ |
| Android | ✅ |
| Spotify (como upload) | ✅ |

---

## 🐛 Troubleshooting

### Erro: "No such program: 'lame'"

**Causa:** Encoder LAME não instalado

**Solução:**
```bash
# Debian/Ubuntu
sudo apt install lame

# Fedora
sudo dnf install lame

# Arch
sudo pacman -S lame
```

### Arquivo de saída está vazio

**Causa:** Áudio não encontrado no vídeo ou erro de codificação

**Solução:**
```bash
# Verifique áudio na entrada
ffprobe input.mp4 | grep -i audio

# Verifique codec de saída
ffprobe output.mp3 | grep codec

# Tente com debug
ffmpeg -v debug -i input.mp4 -acodec libmp3lame -b:a 320k output.mp3
```

### Qualidade de áudio ruim

**Causa:** Bitrate muito baixo ou codec antigo

**Solução:**
```bash
# Use LAME versão atual (não mp3lame antigo)
-acodec libmp3lame

# Bitrate mais alto
-b:a 320k

# VBR (variable bitrate)
-b:a 320k -vbr 2
```

### Metadados não preservados

**Causa:** Tags não reconhecidas ou incompatíveis

**Solução:**
```bash
# Use ID3v2.3 (mais compatível)
-id3v2_version 3

# Remova tags corrompidas
ffprobe input.mp4 | grep -i "Tag"
```

---

## 📊 Comparativo de Bitrates

| Bitrate | Qualidade | Tamanho (3 min) | Uso Recomendado |
|---------|-----------|-----------------|-----------------|
| 64 kbps | Baixa | ~1.5 MB | Rádio, arquivos antigos |
| 96 kbps | Média | ~2.3 MB | Podcasts, voz |
| 128 kbps | Boa | ~3 MB | Streaming, mobile |
| 192 kbps | Muito boa | ~4.6 MB | Música geral |
| 256 kbps | Excelente | ~6.1 MB | Audiophile |
| 320 kbps | Máxima | ~7.5 MB | Mastering, coleções |

**Recomendação:** Use 320 kbps para máxima qualidade.

---

## 💡 Dicas de Produtivity

### Workflow Típico

```bash
# 1. Extrair áudio para MP3
./extract-audio-mp3.sh video.mp4

# 2. Normalizar volume
ffmpeg -i audio.mp3 -af loudnorm -y audio_normalized.mp3

# 3. Criar versão para streaming
ffmpeg -i audio.mp3 -b:a 128k -ar 44100 audio_stream.mp3
```

### Batch Processing

```bash
# Converter toda pasta de vídeos
for f in *.mp4; do
  ./extract-audio-mp3.sh "$f"
done

# Com paralelização
./extract-audio-mp3.sh *.mp4 *.mov *.mkv
```

### Criar Playlist

```bash
# Gerar playlist M3U
ls *.mp3 | while read f; do
  echo "file://${f}"
done > playlist.m3u

# Gerar playlist XSPF
ls *.mp3 | while read f; do
  echo "<media><location>${f}</location></media>"
done > playlist.xspf
```

---

## 📚 Referências

- [LAME MP3 Encoder](https://lame.sourceforge.io/)
- [MP3 Bitrate Guide](https://www.vice.com/en/article/what-bitrate-should-i-use-for-mp3-files)
- [FFmpeg MP3 Encoding](https://trac.ffmpeg.org/wiki/Encode/MP3)
- [Psychoacoustics in MP3](https://en.wikipedia.org/wiki/Psychoacoustics)

---

## 🔄 Versões

### v1.0 (Atual)
- Extração de áudio para MP3
- Bitrate 320 kbps máximo
- Processamento paralelo
- Suporte a batch processing

### Roadmap
- [ ] Extração de múltiplas faixas
- [ ] Normalização automática de volume
- [ ] Preservação de metadados ID3
- [ ] Suporte a playlists automáticas
- [ ] Conversão para formatos lossless (FLAC/ALAC)

---

*Última atualização: 2026-09-29*
