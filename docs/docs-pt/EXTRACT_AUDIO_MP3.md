# Extract Audio MP3

Script para extrair áudio em formato MP3 (320kbps) de múltiplos vídeos em paralelo.

---

## 📌 Visão Geral

**O que faz:** Extrai trilha de áudio de vídeo e converte para MP3 320kbps com múltiplos arquivos processados em paralelo.

**Quando usar:**
- Separação de áudio de vídeo
- Archivos de música para streaming
- Backup de trilha sonora
- Archivos para portáteis

**Formatos de entrada:**
- MP4, MOV, MKV, AVI, WVM
- Qualquer vídeo com áudio

**Formato de saída:**
- MP3 (320kbps CBR)
- Pasta 'audio/' no mesmo diretório

---

## 🚀 Uso Básico

### Via Dolphin (Recomendado)

1. Selecione múltiplos arquivos de vídeo
2. Clique direito → **Creator Toolkit** → **Extract Audio MP3**
3. Aguarda conclusão

### Via Terminal

```bash
# Extrair áudio de um arquivo
./extract-audio-mp3.sh video.mp4

# Extrair de múltiplos arquivos
./extract-audio-mp3.sh video1.mp4 video2.mp4

# Extrair de pasta inteira
./extract-audio-mp3.sh *.mp4
```

**Saída:** `audio/video.mp3` (320kbps CBR)

---

## ⚙️ Parâmetros Técnicos

### FFmpeg Command (Internal)

```bash
ffmpeg -i "$input" \
  -vn \
  -acodec libmp3lame \
  -b:a 320k \
  -ar 44100 \
  -ac 2 \
  "$output"
```

### Parâmetros Explicados

| Parâmetro | Valor | Significado |
|-----------|-------|-------------|
| `-vn` | — | Sem vídeo |
| `-acodec libmp3lame` | — | Codec MP3 LAME |
| `-b:a 320k` | 320kbps | Bitrate máximo MP3 |
| `-ar 44100` | 44.1kHz | Sample rate padrão CD |
| `-ac 2` | 2 | Stereo |

### Especificações MP3

| Propriedade | Valor |
|-------------|-------|
| Codec | MP3 (MPEG-1 Audio Layer III) |
| Bitrate | 320kbps CBR |
| Sample Rate | 44.1kHz |
| Channels | Stereo |
| Compatibilidade | Universal |

### Qualidade MP3

| Bitrate | Qualidade | Tamanho (3min) |
|---------|-----------|-----------------|
| 128kbps | Baixa | ~3MB |
| 192kbps | Média | ~5MB |
| 320kbps | Máxima | ~8MB |

### Suporte de Dispositivo

| Dispositivo | Suporte |
|-------------|---------|
| PC | ✅ Universal |
| Mobile | ✅ Universal |
| Car audio | ✅ Universal |
| Web | ✅ Universal |

---

## 🔧 Customização

### Ajustar Bitrate

Edite o script e altere `-b:a`:

```bash
# Máxima qualidade (padrão)
-b:a 320k

# Qualidade média
-b:a 192k

# Qualidade mínima
-b:a 128k
```

### Mudar Sample Rate

```bash
# CD quality (padrão)
-ar 44100

# Alta qualidade
-ar 48000

# Streaming
-ar 44100
```

### Converter para Mono

```bash
# Mono para economizar espaço
-ac 1

# Stereo (padrão)
-ac 2
```

### Usar VBR (Variable Bitrate)

```bash
# VBR qualidade máxima
-b:a:vbr 2

# VBR médio
-b:a:vbr 3

# CBR fixo (padrão)
-b:a 320k
```

### Adicionar Tags ID3

```bash
# Tags ID3 v2.3
-id3v2 -v2.3 \
  -a "Artista" \
  -t "Título" \
  -A "Álbum" \
  -d "Ano"

# Tags ID3 v2.4
-id3v2 -v2.4 \
  --title "Título" \
  --artist "Artista" \
  --album "Álbum" \
  --date "2026"
```

### Processar em Lote com FFmpeg

```bash
# Batch extraction com tags
for video in *.mp4; do
    ffmpeg -i "$video" -vn -acodec libmp3lame -b:a 320k \
      -id3v2 -t "$(basename $video .mp4)" \
      "${video%.mp4}.mp3"
done
```

### Filtrar por Faixa de Áudio

```bash
# Extrair apenas faixa 0
-map 0:a:0

# Extrair todas as faixas
-map 0:a
```

---

## ⚠️ Limitações

### Compatibilidade

| Plataforma | Suporte |
|------------|---------|
| Universal | ✅ |
| Web browsers | ✅ |
| Mobile apps | ✅ |
| Players | ✅ |

### Arquivos

| Item | Limitação |
|------|-----------|
| Mono | Suportado |
| Stereo | Suportado |
| 5.1 Surround | Downmix para stereo |
| 7.1 Surround | Downmix para stereo |

### Codec Requirements

- FFmpeg com suporte a MP3 LAME
- Biblioteca libmp3lame

---

## 🐛 Troubleshooting

### Erro: "mp3lame not found"

**Causa:** Codec MP3 não instalado

**Solução:**
```bash
# Instalar codec LAME
sudo apt install ffmpeg libmp3lame

# Verificar instalação
ffmpeg -encoders
```

### Arquivo muito pequeno

**Causa:** Bitrate muito baixo ou arquivo original tem pouco áudio

**Solução:**
```bash
# Verifique bitrate
ffprobe audio.mp3 -show_entries stream=bit_rate

# Ajuste para CBR fixo
-b:a 320k
```

### Tags não aplicadas

**Causa:** Arquivo corrompido ou tags inválidas

**Solução:**
```bash
# Verifique tags
mediainfo audio.mp3

# Ou use tool externo
id3v2 -a "Artista" audio.mp3
```

---

## 💡 Dicas de Productivity

### Workflow Podcast

```bash
# 1. Extrair áudio
./extract-audio-mp3.sh podcast.mp4

# 2. Organizar por episódio
mv audio/ podcast_001/
```

### Archive Música

```bash
# Criar biblioteca MP3
mkdir music_library
cp *.mp3 music_library/
```

### Comparar com AAC

```bash
# Extrair MP3
./extract-audio-mp3.sh video.mp4

# Extrair AAC
./extract-audio-aac.sh video.mp4

# Comparar tamanhos
ls -lh *.mp3 *.m4a
```

### Batch Processing com Tags

```bash
# Extrair todos com tags ID3
for video in *.mp4; do
    ffmpeg -i "$video" -vn -acodec libmp3lame -b:a 320k \
      -id3v2 -t "$(basename $video .mp4)" \
      "${video%.mp4}.mp3"
done
```

---

## 📚 Referências

- [MP3 Specification](https://en.wikipedia.org/wiki/MP3)
- [LAME MP3 Encoder](https://lame.sourceforge.io/)
- [FFmpeg MP3 Encoding](https://ffmpeg.org/ffmpeg-codecs.html#Mp3)

---

## 🔄 Versões

### v1.0 (Atual)
- Extração MP3 320kbps
- Downmix automático para stereo
- Organização automática

### Roadmap
- [ ] Suporte a VBR automático
- [ ] Tags ID3 avançadas
- [ ] Normalização de volume
- [ ] Suporte a faixas múltiplas

---

*Última atualização: 2026-09-29*