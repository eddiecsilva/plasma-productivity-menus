# Codificação de Áudio ALAC (Apple Lossless Audio Codec)

Script para converter áudio para formato ALAC (Apple Lossless), um codec de áudio sem perdas compatível com macOS e dispositivos Apple.

---

## 📌 Visão Geral

**O que faz:** Converte arquivos de áudio para o formato ALAC mantendo qualidade lossless (sem perdas).

**Quando usar:**
- Arquivos para dispositivos Apple (iPhone, iPad, Mac)
- Preservação de qualidade original sem compressão
- Compatibilidade com iTunes/Music app
- Mastering de áudio para distribuição

**Formatos de entrada:**
- MP4, MOV, MKV, AVI, WebM, FLAC, WAV

**Formato de saída:**
- MP4 ou MOV com codec ALAC

---

## 🚀 Uso Básico

### Via Dolphin (Recomendado)

1. Selecione um ou mais arquivos de áudio/vídeo
2. Clique direito → **Creator Toolkit** → **Encode Audio to ALAC**
3. Aguarda conclusão

### Via Terminal

```bash
# Codificar um arquivo
./encode-audio-alac.sh audio_origem.mp4

# Codificar múltiplos arquivos
./encode-audio-alac.sh track1.mp4 track2.mov track3.mkv
```

**Saída:** `audio_origem-alac.mp4`

---

## ⚙️ Parâmetros Técnicos

### FFmpeg Command (Internal)

```bash
ffmpeg -hide_banner -i "$input" \
  -map 0 \
  -c:v copy \
  -c:a alac \
  -movflags +faststart \
  -y "$output"
```

### Parâmetros Explicados

| Parâmetro | Valor | Significado |
|-----------|-------|-------------|
| `-hide_banner` | — | Esconde banner do FFmpeg |
| `-map 0` | — | Mapeia todos os streams da entrada |
| `-c:v copy` | — | Copia vídeo sem re-encodificar |
| `-c:a alac` | — | Codec de áudio ALAC (lossless) |
| `-movflags +faststart` | — | Streaming otimizado para web |
| `-y` | — | Overwrite sem pergunta |

### Características do ALAC

| Característica | Valor |
|----------------|-------|
| Tipo de compressão | Lossless (sem perdas) |
| Qualidade | Idêntico ao original (CD-quality ou melhor) |
| Ratio de compressão | ~50% do WAV/PCM |
| Compatibilidade | macOS, iOS, iPadOS |
| Bitrate mínimo | 576 kbps (16-bit/44.1kHz) |
| Bitrate máximo | 2160 kbps (24-bit/192kHz) |

---

## 🔧 Customização

### Forçar Resolução de Vídeo (para vídeos)

Adicione filtros ao script para downscale vídeos:

```bash
# Downscale automático para 1280x720
-c:v copy -vf "scale=1280:720:force_original_aspect_ratio=decrease,pad=1280:720:(ow-iw)/2:(oh-ih)/2"
```

### Codec de Vídeo Diferente

```bash
# H.264 (compatibilidade universal)
-c:v libx264 -crf 23 -preset medium

# H.265 (menor tamanho)
-c:v hevc_nvenc -preset medium -crf 28
```

### Bitrate de Áudio Específico

```bash
# 16-bit/44.1kHz padrão (CD quality)
-c:a alac

# 24-bit/96kHz (high-resolution)
# (ALAC automaticamente detecta)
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
| OGG | ✅ (com conversão) |

### Compatibilidade de Player

| Player | ALAC |
|--------|------|
| VLC | ✅ |
| MPV | ✅ |
| macOS QuickTime | ✅ Nativo |
| iOS Music | ✅ Nativo |
| Windows Media Player | ❌ (precisa codec) |

**Recomendação:** Use players com codec ALAC incluso (VLC, MPV, players macOS).

---

## 🐛 Troubleshooting

### Erro: "Codec 'alac' não encontrado"

**Causa:** FFmpeg não instalado ou codec não licenciado

**Solução:**
```bash
# Verifique instalação
ffmpeg -codecs | grep alac

# Se não aparecer, instale codec
sudo apt install ffmpeg

# Ou recompile FFmpeg com suporte ALAC
```

### Erro: "Output file is not writable"

**Causa:** Permissão de arquivo ou espaço insuficiente

**Solução:**
```bash
# Verifique espaço
df -h .

# Verifique permissões
ls -la nome-origem.mp4

# Execute com sudo se necessário
sudo ./encode-audio-alac.sh input.mp4
```

### Arquivo de saída não abre no Windows

**Causa:** Codec ALAC não suportado nativamente

**Solução:**
```bash
# Converta para AAC (compatível Windows)
ffmpeg -i input.mp4 -c:v copy -c:a aac -b:a 128k output.mp4

# Ou converta para MP3
ffmpeg -i input.mp4 -c:a libmp3lame -b:a 320k output.mp3
```

---

## 📊 Comparativo de Formatos

| Formato | Tamanho (1 hora) | Qualidade | Compatibilidade |
|---------|------------------|-----------|-----------------|
| WAV | ~100 MB | Lossless | Universal |
| FLAC | ~50 MB | Lossless | Universal |
| ALAC | ~50 MB | Lossless | Apple |
| AAC | ~30 MB | Lossy | Universal |
| MP3 | ~20 MB | Lossy | Universal |

**Recomendação:** Use ALAC para dispositivos Apple, FLAC para universal.

---

## 💡 Dicas de Produtivity

### Workflow Típico

```bash
# 1. Extrair áudio de vídeo
./extract-audio-mp3.sh video.mp4

# 2. Codificar para ALAC (lossless)
./encode-audio-alac.sh audio.wav

# 3. Gerar versão AAC para distribuição
ffmpeg -i audio.alac.mp4 -c:a aac -b:a 128k audio.mp4
```

### Batch Processing

```bash
# Converter todos os arquivos de áudio
./encode-audio-alac.sh *.mp4 *.mov *.wav

# Converter apenas MP4
./encode-audio-alac.sh *.mp4
```

### Verificar Qualidade

```bash
# Verifique metadados
ffprobe output-alac.mp4 | grep -i codec

# Compare com original
./encode-audio-alac.sh original.mp4
./encode-audio-alac.sh original.mp4
# Os dois arquivos devem ter mesmo checksum SHA256
```

---

## 📚 Referências

- [ALAC Specification](https://developer.apple.com/library/archive/documentation/QuickTime/QTFF/QTFFChap2/qtff2.html)
- [FFmpeg ALAC Documentation](https://trac.ffmpeg.org/wiki/Encode/ALAC)
- [Apple Lossless Audio Codec](https://en.wikipedia.org/wiki/Apple_Lossless_Audio_Coding)
- [Comparison: ALAC vs FLAC](https://www.audiosciencereview.com/forum/index.php?threads/alac-vs-flac.6390/)

---

## 🔄 Versões

### v1.0 (Atual)
- Codificação ALAC básica
- Suporte a batch processing
- Overwrite automático
- Streaming otimizado (+faststart)

### Roadmap
- [ ] Parâmetros customizáveis via CLI
- [ ] Suporte a metadados ID3
- [ ] Batch encoding com progress bar
- [ ] Verificação de qualidade automática
- [ ] Exportação para Apple Music format

---

*Última atualização: 2026-09-29*
