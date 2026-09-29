# Conversão de Formato de Áudio

Script para converter arquivos de áudio entre diferentes formatos e codecs.

---

## 📌 Visão Geral

**O que faz:** Converte arquivos de áudio entre formatos (MP3, WAV, FLAC, ALAC, OGG, AAC, etc.).

**Quando usar:**
- Compatibilidade entre dispositivos
- Redução de tamanho de arquivo
- Qualidade lossless vs lossy
- Arquivos para distribuição
- Conversão para formatos específicos

**Formatos de entrada:**
- MP3, WAV, FLAC, ALAC, OGG, AAC, M4A, AIFF, WMA

**Formatos de saída:**
- MP3, WAV, FLAC, ALAC, OGG, AAC, M4A, AIFF

---

## 🚀 Uso Básico

### Via Dolphin (Recomendado)

1. Selecione um ou mais arquivos de áudio
2. Clique direito → **Creator Toolkit** → **Convert Audio Format**
3. Selecione formato de saída
4. Aguarda conclusão

### Via Terminal

```bash
# Converter para MP3
./convert-audio-format.sh input.flac output.mp3

# Converter para WAV
./convert-audio-format.sh input.mp3 output.wav

# Converter para FLAC
./convert-audio-format.sh input.mp4 output.flac

# Converter para ALAC
./convert-audio-format.sh input.wav output.m4a
```

**Saída:** `output.ext` (formato selecionado)

---

## ⚙️ Parâmetros Técnicos

### FFmpeg Command (Internal - Base)

```bash
ffmpeg -hide_banner -i "$input" \
  -c:a ${CODEC} \
  -ar ${SAMPLE_RATE} \
  -ac ${CHANNELS} \
  -b:a ${BITRATE} \
  "${output}"
```

### Parâmetros Explicados

| Parâmetro | Valor | Significado |
|-----------|-------|-------------|
| `-c:a` | Codec | Codec de áudio de saída |
| `-ar` | Sample Rate | Taxa de amostragem (44100, 48000, 96000) |
| `-ac` | Channels | Canais (1=mono, 2=stereo) |
| `-b:a` | Bitrate | Bitrate (opcional para lossless) |

### Coefficients de Conversão

| Formato | Codec FFmpeg | Lossless |
|---------|--------------|----------|
| MP3 | libmp3lame | ❌ |
| WAV | pcm_s16le | ✅ |
| FLAC | flac | ✅ |
| ALAC | alac | ✅ |
| OGG | libvorbis | ❌ |
| AAC | aac | ❌ |
| M4A | aac | ❌ |

---

## 🔧 Customização

### Conversões Prontas

Edite o script para diferentes formatos:

```bash
# Para MP3 (320 kbps)
CODEC=libmp3lame:BITRATE=320k

# Para WAV (16-bit/44.1kHz)
CODEC=pcm_s16le:AR=44100:AC=2

# Para FLAC (lossless)
CODEC=flac:AR=48000:AC=2

# Para ALAC (Apple)
CODEC=alac:AR=48000:AC=2

# Para OGG Vorbis (320 kbps)
CODEC=libvorbis:BITRATE=320k

# Para AAC (256 kbps)
CODEC=aac:BITRATE=256k:AC=2
```

### Converter com Normalização

```bash
# Normalizar antes de converter
-af "loudnorm=I=-16:TP=-1.5" \
-c:a ${CODEC} -b:a ${BITRATE}
```

### Preservar Metadados

```bash
# Copiar metadados da entrada
-map_metadata 0

# Mapear tags específicas
-metadata title="$TITLE" \
-metadata artist="$ARTIST" \
-metadata album="$ALBUM" \
-metadata track="$TRACK"
```

### Converter com Downsample

```bash
# Downsample para CD quality
-ar 44100

# Upsample para Hi-Res
-ar 96000
```

### Converter com Mono/Stereo

```bash
# Mono
-ac 1

# Stereo
-ac 2
```

---

## ⚠️ Limitações

### Suporte a Formato

| Entrada | Suporte |
|---------|---------|
| MP3 | ✅ |
| WAV | ✅ |
| FLAC | ✅ |
| ALAC | ✅ |
| OGG | ✅ |
| M4A | ✅ |
| AIFF | ✅ |
| WMA | ✅ |

### Perda de Qualidade

| Conversão | Perda |
|-----------|-------|
| WAV → MP3 | Alta |
| FLAC → MP3 | Alta |
| WAV → AAC | Média |
| FLAC → AAC | Média |
| WAV → FLAC | Nenhuma |
| MP3 → WAV | Nenhuma (expansion) |
| ALAC → MP3 | Alta |

**Nota:** Conversões lossy → lossy causam degradação cumulativa.

### Compatibilidade de Player

| Player | MP3 | WAV | FLAC | ALAC | OGG | AAC |
|--------|-----|-----|------|------|-----|-----|
| VLC | ✅ | ✅ | ✅ | ✅ | ✅ | ✅ |
| Windows | ✅ | ✅ | ✅ | ❌ | ✅ | ✅ |
| macOS | ✅ | ✅ | ✅ | ✅ | ✅ | ✅ |
| iOS | ✅ | ✅ | ✅ | ✅ | ❌ | ✅ |
| Android | ✅ | ✅ | ✅ | ❌ | ✅ | ✅ |

---

## 🐛 Troubleshooting

### Arquivo de saída corrompido

**Causa:** Erro de codificação ou buffer

**Solução:**
```bash
# Verifique espaço em disco
df -h .

# Verifique permissões
ls -la output.ext

# Execute com debug
ffmpeg -v debug -i input.flac -c:a libmp3lame -b:a 320k output.mp3
```

### Erro: "Codec not found"

**Causa:** Codec não disponível

**Solução:**
```bash
# Verifique codecs
ffmpeg -codecs | grep -E "libmp3lame|flac|alac"

# Instale codec
sudo apt install ffmpeg

# Ou recompile FFmpeg
```

### Arquivo de saída muito grande

**Causa:** Bitrate ou sample rate muito alto

**Solução:**
```bash
# Reduza bitrate
-b:a 192k

# Reduza sample rate
-ar 44100

# Use formato lossy
-c:a libmp3lame
```

### Metadados não preservados

**Causa:** Codec não suporta metadados

**Solução:**
```bash
# MP3 precisa LAME
-acodec libmp3lame

# FLAC suporta metadados nativos
-acodec flac
```

---

## 📊 Comparativo de Formatos

| Formato | Tamanho (1 hora) | Qualidade | Compatibilidade | Uso |
|---------|------------------|-----------|-----------------|-----|
| WAV 16/44.1 | ~100 MB | Lossless | Universal | Mastering, CD |
| FLAC 16/44.1 | ~50 MB | Lossless | Universal | Distribuição |
| ALAC 16/44.1 | ~50 MB | Lossless | Apple | Apple devices |
| MP3 320 | ~100 MB | Lossy (alta) | Universal | Streaming |
| MP3 128 | ~40 MB | Lossy (média) | Universal | Mobile |
| AAC 256 | ~80 MB | Lossy (alta) | Universal | Streaming |
| OGG 320 | ~70 MB | Lossy (alta) | Linux | Linux/Android |

**Recomendação:** FLAC para qualidade, MP3/AAC para compatibilidade.

---

## 💡 Dicas de Produtivity

### Workflow Típico

```bash
# 1. Converter para FLAC (master)
./convert-audio-format.sh input.m4a master.flac

# 2. Criar versão MP3 para distribuição
./convert-audio-format.sh master.flac track.mp3

# 3. Criar versão AAC para Apple
./convert-audio-format.sh master.flac track.m4a
```

### Batch Processing

```bash
# Converter toda pasta para MP3
for f in *.flac; do
  ./convert-audio-format.sh "$f" "${f%.flac}.mp3"
done

# Converter para múltiplos formatos
./convert-audio-format.sh *.mp4 *.mov *.flac
```

### Comparar Tamaños

```bash
# Converter e comparar
./convert-audio-format.sh input.flac output1.mp3
./convert-audio-format.sh input.flac output2.mp3
ls -lh output1.mp3 output2.mp3
```

---

## 📚 Referências

- [FFmpeg Audio Conversion](https://trac.ffmpeg.org/wiki/Conversion)
- [Audio Format Comparison](https://en.wikipedia.org/wiki/Audio_format)
- [Lossless vs Lossy](https://www.audiosciencereview.com/forum/index.php?threads/lossless-vs-lossy.4425/)
- [Codec Comparison Chart](https://en.wikipedia.org/wiki/Audio_compression)

---

## 🔄 Versões

### v1.0 (Planejado)
- Conversão entre múltiplos formatos
- Preservação de metadados
- Batch processing
- Opções de qualidade

### Roadmap
- [ ] Implementar script convert-audio-format.sh
- [ ] Suporte a múltiplos formatos via CLI
- [ ] Preservação automática de metadados
- [ ] Conversão em lote com GUI
- [ ] Verificação de qualidade pós-conversão

---

*Última atualização: 2026-09-29*
