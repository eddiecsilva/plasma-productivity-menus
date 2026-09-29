# Remoção de Faixas de Áudio

Script para remover completamente todas as faixas de áudio de arquivos de vídeo, resultando em arquivos de vídeo sem som.

---

## 📌 Visão Geral

**O que faz:** Remove todas as faixas de áudio de arquivos de vídeo, mantendo apenas o vídeo.

**Quando usar:**
- Criar versões "sem áudio" para compartilhamento
- Remover direitos autorais de áudio (com cuidado legal)
- Arquivos para playback em ambientes silenciosos
- Preparação para dublagem
- Arquivos para playback em dispositivos sem saída de áudio

**Formatos de entrada:**
- MP4, MOV, MKV, AVI, WebM

**Formato de saída:**
- MP4/MOV sem áudio

---

## 🚀 Uso Básico

### Via Dolphin (Recomendado)

1. Selecione um ou mais arquivos de vídeo
2. Clique direito → **Creator Toolkit** → **Remove Audio Tracks**
3. Aguarda conclusão

### Via Terminal

```bash
# Remover áudio de um arquivo
./remove-audio-tracks.sh video_origem.mp4

# Remover áudio de múltiplos arquivos
./remove-audio-tracks.sh video1.mp4 video2.mkv video3.mov
```

**Saída:** `sem-audio/video_origem-origem.mp4`

---

## ⚙️ Parâmetros Técnicos

### FFmpeg Command (Internal)

```bash
ffmpeg -hide_banner -y -i "$input" \
  -an \
  -c:v copy \
  -c:s copy \
  -map_metadata 0 \
  -movflags +faststart \
  "$output"
```

### Parâmetros Explicados

| Parâmetro | Valor | Significado |
|-----------|-------|-------------|
| `-hide_banner` | — | Esconde banner do FFmpeg |
| `-y` | — | Overwrite sem pergunta |
| `-an` | — | **Remover áudio** (no audio) |
| `-c:v copy` | — | Copiar vídeo sem re-encodificar |
| `-c:s copy` | — | Copiar subtitles sem re-encodificar |
| `-map_metadata 0` | — | Preservar metadados |
| `-movflags +faststart` | — | Streaming otimizado |

### Características da Remoção de Áudio

| Característica | Valor |
|----------------|-------|
| Tipo de operação | Remoção (não conversão) |
| Redução de tamanho | ~10-15% (apenas áudio removido) |
| Qualidade de vídeo | Mantida (copy) |
| Qualidade de subs | Mantida (copy) |
| Tempo de processamento | Muito rápido |

---

## 🔧 Customização

### Remover Apenas Áudio Específico

Edite o script para remover faixas específicas:

```bash
# Remover apenas áudio interno, manter subs
-an -c:s copy

# Remover áudio e subs
-an -c:s copy -c:v copy

# Remover áudio e manter apenas vídeo
-an -c:v copy
```

### Forçar Re-encoding de Vídeo

```bash
# Re-encode vídeo (reduz tamanho)
-c:v libx264 -crf 23

# Re-encode com H.265
-c:v hevc_nvenc -crf 28
```

### Remover Subtítulos

```bash
# Remover subs
-c:s none

# Remover subs e áudio
-an -c:s none
```

### Preservar ou Remover Metadados

```bash
# Remover metadados
-map_metadata -1

# Manter todos os metadados
-map_metadata 0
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
| FLV | ✅ |

### Redução de Tamanho

| Tipo de Áudio | Redução |
|---------------|---------|
| AAC (128kbps) | ~10 MB/hora |
| AAC (256kbps) | ~20 MB/hora |
| MP3 (320kbps) | ~30 MB/hora |
| FLAC (lossless) | ~50 MB/hora |
| Opus (128kbps) | ~8 MB/hora |

**Nota:** A redução total depende do bitrate da faixa de áudio original.

### Compatibilidade de Player

| Player | Sem Áudio |
|--------|-----------|
| VLC | ✅ |
| MPV | ✅ |
| Windows Media Player | ✅ |
| macOS QuickTime | ✅ |
| iPhone/iPad | ✅ |
| Android | ✅ |

---

## 🐛 Troubleshooting

### Arquivo de saída não tem vídeo

**Causa:** Erro de processamento ou arquivo corrompido

**Solução:**
```bash
# Verifique o arquivo de saída
ffprobe output.mp4 | grep -i "Video"

# Se não aparecer, tente sem flags
ffmpeg -hide_banner -y -i input.mp4 -an -c:v copy output.mp4
```

### Erro: "No such filter"

**Causa:** Filtro não disponível no FFmpeg instalado

**Solução:**
```bash
# Verifique filtros disponíveis
ffmpeg -filters

# Reinstale FFmpeg completo
sudo apt install --reinstall ffmpeg
```

### Arquivo de saída com áudio residual

**Causa:** Múltiplas faixas de áudio na entrada

**Solução:**
```bash
# Verifique faixas de áudio
ffprobe input.mp4 | grep -i "Audio"

# Force remoção de todas
-an -c:a null
```

### Arquivo muito grande

**Causa:** Áudio não foi removido corretamente

**Solução:**
```bash
# Verifique se áudio está presente
ffprobe output.mp4 | grep -i "Audio"

# Force remoção
-an
```

---

## 📊 Comparativo de Tamanho

| Formato | Com Áudio | Sem Áudio | Redução |
|---------|-----------|-----------|---------|
| MP4 AAC | 100 MB | 90 MB | 10% |
| MKV FLAC | 150 MB | 100 MB | 33% |
| MOV Opus | 80 MB | 70 MB | 12.5% |

**Nota:** A redução varia conforme o bitrate e duração do áudio.

---

## 💡 Dicas de Produtivity

### Workflow Típico

```bash
# 1. Remover áudio
./remove-audio-tracks.sh video.mp4

# 2. Adicionar áudio dublado
ffmpeg -i video_no_audio.mp4 -i dub.mp3 \
  -c:v copy -c:a aac -b:a 128k \
  video_dublado.mp4
```

### Batch Processing

```bash
# Processar todos os vídeos
./remove-audio-tracks.sh *.mp4 *.mkv *.mov

# Com paralelização
for f in *.mp4; do
  ./remove-audio-tracks.sh "$f"
done
```

### Criar Versões Múltiplas

```bash
# Versão sem áudio
./remove-audio-tracks.sh original.mp4

# Versão com áudio AAC
./encode-audio-alac.sh original.mp4

# Versão com áudio removido para backup
cp original.mp4 backup/
./remove-audio-tracks.sh original.mp4
```

---

## 📚 Referências

- [FFmpeg Audio Removal](https://trac.ffmpeg.org/wiki/Removing)
- [FFmpeg Audio Filters](https://ffmpeg.org/ffmpeg-filters.html#Audio-Filters)
- [AAC vs MP3](https://en.wikipedia.org/wiki/AAC_(audio_codec))

---

## 🔄 Versões

### v1.0 (Atual)
- Remoção de áudio
- Preservação de vídeo (copy)
- Preservação de subtitles
- Overwrite automático

### Roadmap
- [ ] Seleção de faixa de áudio específica
- [ ] Remoção de áudio parcial (faixas de tempo)
- [ ] Adição de áudio após remoção
- [ ] Normalização de metadados
- [ ] Suporte a múltiplas saídas

---

*Última atualização: 2026-09-29*
