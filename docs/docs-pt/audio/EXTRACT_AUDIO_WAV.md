# Extração de Áudio para WAV (PCM)

Script para extrair áudio de vídeos e converter para formato WAV PCM (Pulse Code Modulation), um formato de áudio não comprimido.

---

## 📌 Visão Geral

**O que faz:** Extrai o áudio de arquivos de vídeo e converte para WAV PCM (não comprimido, alta qualidade).

**Quando usar:**
- Mastering de áudio profissional
- Arquivos de referência para edição
- Preservação de qualidade original
- Trabalhos de pós-produção
- Áudio para aplicativos de áudio

**Formatos de entrada:**
- MP4, MOV, MKV, AVI, WebM, FLAC, WAV

**Formato de saída:**
- WAV (PCM, 24-bit/48kHz)

---

## 🚀 Uso Básico

### Via Dolphin (Recomendado)

1. Selecione um ou mais arquivos de vídeo/áudio
2. Clique direito → **Creator Toolkit** → **Extract Audio to WAV**
3. Aguarda conclusão

### Via Terminal

```bash
# Extrair um arquivo
./extract-audio-mp3.sh video_origem.mp4

# Extrair múltiplos arquivos
./extract-audio-mp3.sh video1.mp4 video2.mkv video3.avi
```

**Saída:** `video_origem-converted.wav`

---

## ⚙️ Parâmetros Técnicos

### FFmpeg Command (Internal)

```bash
ffmpeg -hide_banner -i "$input" \
  -c:a pcm_s24le \
  "${output}"
```

### Parâmetros Explicados

| Parâmetro | Valor | Significado |
|-----------|-------|-------------|
| `-hide_banner` | — | Esconde banner do FFmpeg |
| `-c:a pcm_s24le` | — | PCM 24-bit little-endian |
| `-ar 48000` | — | Sample rate 48 kHz (padrão vídeo) |
| `-ac 2` | — | 2 canais estéreo |

### Parâmetros Avançados (Opcionais)

```bash
# PCM 16-bit (CD quality)
-c:a pcm_s16le -ar 44100 -ac 2

# PCM 24-bit (high-resolution)
-c:a pcm_s24le -ar 48000 -ac 2

# PCM 32-bit float (mastering)
-c:a pcm_f32le -ar 96000 -ac 2

# Mono
-c:a pcm_s16le -ac 1
```

### Características do WAV PCM

| Característica | Valor |
|----------------|-------|
| Tipo de compressão | Não comprimido (raw) |
| Qualidade | Original (lossless) |
| Sample rate | 44.1kHz, 48kHz, 96kHz |
| Bit depth | 16-bit, 24-bit, 32-bit |
| Compatibilidade | Universal |
| Tamanho | ~10 MB/minuto (16-bit/44.1kHz) |
| Tamanho | ~15 MB/minuto (24-bit/48kHz) |

---

## 🔧 Customização

### Ajustar Sample Rate e Bit Depth

Edite o script para parâmetros diferentes:

```bash
# CD Quality (padrão áudio)
pcm_s16le -ar 44100

# DVD/Video Quality (padrão vídeo)
pcm_s24le -ar 48000

# High-Resolution Audio
pcm_s24le -ar 96000

# Mastering Quality
pcm_f32le -ar 192000
```

### Converter Mono para Estéreo

```bash
# Converter mono para estéreo
-c:a pcm_s16le -ac 2 -af "pan=stereo|c0=0.7*in0|c1=0.7*in0"
```

### Aplicar Filtros de Áudio

```bash
# Equalização
-c:a pcm_s24le -ar 48000 -af "eq=t=33500:tp=200:tg=-20"

# Remover ruído
-c:a pcm_s24le -ar 48000 -af "noisereduce"

# Normalizar
-c:a pcm_s24le -ar 48000 -af "volumedetect,volume=1.0"
```

### Preservar Metadados

```bash
# Adicionar metadados básicos
-mid "Original" -midv "2.0" -midp "Creator Toolkit"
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

### Tamanho do Arquivo

| Formato | Tamanho (3 min) |
|---------|-----------------|
| WAV 16-bit/44.1kHz | ~9 MB |
| WAV 24-bit/48kHz | ~13 MB |
| WAV 24-bit/96kHz | ~26 MB |

**Nota:** Arquivos WAV podem ser muito grandes para armazenamento em massa.

### Compatibilidade de Player

| Player | WAV |
|--------|-----|
| VLC | ✅ |
| MPV | ✅ |
| Windows Media Player | ✅ |
| macOS QuickTime | ✅ |
| iPhone/iPad | ✅ |
| Android | ✅ |

---

## 🐛 Troubleshooting

### Arquivo de saída muito grande

**Causa:** Bit depth ou sample rate muito alto

**Solução:**
```bash
# Use 16-bit/44.1kHz (CD quality)
-c:a pcm_s16le -ar 44100

# Ou AAC para armazenamento
./extract-audio-mp3.sh input.mp4
```

### Erro: "pcm_s24le not found"

**Causa:** FFmpeg não compilado com suporte a PCM 24-bit

**Solução:**
```bash
# Verifique codecs
ffmpeg -codecs | grep pcm

# Reinstale FFmpeg com codecs completos
sudo apt install --reinstall ffmpeg
```

### Arquivo de saída com ruído

**Causa:** Áudio de baixa qualidade na fonte

**Solução:**
```bash
# Filtrar ruído
ffmpeg -hide_banner -i input.mp4 \
  -af "noise=threshold=-60dB:sensitivity=0.3" \
  -c:a pcm_s24le output.wav
```

### Tamanho do arquivo inesperado

**Causa:** Sample rate diferente do esperado

**Solução:**
```bash
# Verifique sample rate da entrada
ffprobe input.mp4 | grep -i "Sample rate"

# Force sample rate
-c:a pcm_s24le -ar 48000
```

---

## 📊 Comparativo de Formatos

| Formato | Tamanho (1 hora) | Qualidade | Uso Recomendado |
|---------|------------------|-----------|-----------------|
| WAV 16/44.1 | ~100 MB | CD Quality | Mastering, CD |
| WAV 24/48 | ~150 MB | Video Quality | Pós-produção |
| WAV 24/96 | ~300 MB | Hi-Res | Mastering |
| FLAC 16/44.1 | ~50 MB | Lossless | Distribuição |
| ALAC 16/44.1 | ~50 MB | Lossless | Apple |
| MP3 320 | ~100 MB | Lossy | Streaming |

**Recomendação:** Use WAV 24-bit/48kHz para edição e WAV 16-bit/44.1kHz para distribuição.

---

## 💡 Dicas de Produtivity

### Workflow Típico

```bash
# 1. Extrair para WAV de alta qualidade
./extract-audio-mp3.sh video.mp4

# 2. Aplicar tratamento de áudio
ffmpeg -i audio.wav -af "loudnorm" -c:a pcm_s24le processed.wav

# 3. Criar versão para distribuição
./encode-audio-alac.sh processed.wav
```

### Batch Processing

```bash
# Converter toda pasta para WAV
./extract-audio-mp3.sh *.mp4 *.mov *.mkv

# Converter com paralelização
./extract-audio-mp3.sh *.mp4
```

### Criar Arquivo de Referência

```bash
# Criar WAV de referência com metadados
ffmpeg -i input.mp4 \
  -c:a pcm_s24le -ar 48000 \
  -i "title.txt" \
  -map_metadata 1 \
  reference.wav
```

---

## 📚 Referências

- [WAV Format Specification](https://web.archive.org/web/20190318234601/http://www.cs.unc.edu/~pham/comp120/notes/wave.htm)
- [PCM Audio Guide](https://en.wikipedia.org/wiki/Pulse-code_modulation)
- [FFmpeg PCM Documentation](https://trac.ffmpeg.org/wiki/Encode/PCM)
- [WAV vs FLAC](https://www.audiosciencereview.com/forum/index.php?threads/wav-vs-flac.4425/)

---

## 🔄 Versões

### v1.0 (Atual)
- Extração de áudio para WAV PCM
- 24-bit/48kHz padrão
- Processamento paralelo
- Suporte a batch processing

### Roadmap
- [ ] Suporte a múltiplos sample rates
- [ ] Metadados ID3 em WAV
- [ ] Normalização automática
- [ ] Conversão para formatos lossless
- [ ] Verificação de checksum SHA256

---

*Última atualização: 2026-09-29*
