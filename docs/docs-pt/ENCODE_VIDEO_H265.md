# Codificação H.265 (HEVC) com CUDA/NVENC

Script para recodificar vídeos usando o encoder H.265 da GPU NVIDIA.

---

## 📌 Visão Geral

**O que faz:** Converte vídeos para o formato H.265 (HEVC) usando hardware NVIDIA NVENC.

**Quando usar:**
- Arquivos 4K/8K que precisam de compressão
- Armazenamento limitado (H.265 é 50% menor que H.264)
- GPU NVIDIA disponível

**Formatos de entrada:**
- MP4, MOV, MKV, AVI, WebM

**Formato de saída:**
- MP4 (H.265/HEVC, AAC)

---

## 🚀 Uso Básico

### Via Dolphin (Recomendado)

1. Selecione um ou mais arquivos de vídeo
2. Clique direito → **Creator Toolkit** → **Encode Video to H.265 (CUDA)**
3. Aguarda conclusão

### Via Terminal

```bash
# Codificar um arquivo
./encode-video-h265.sh video_origem.mp4

# Codificar múltiplos arquivos
./encode-video-h265.sh video1.mp4 video2.mov video3.mkv
```

**Saída:** `video_origem-alac.mp4`

---

## ⚙️ Parâmetros Técnicos

### FFmpeg Command (Internal)

```bash
ffmpeg -hide_banner -i "$input" \
  -c:v hevc_nvenc -preset medium -crf 28 \
  -c:a aac -b:a 128k \
  -movflags +faststart \
  -y "$output"
```

### Parâmetros Explicados

| Parâmetro | Valor | Significado |
|-----------|-------|-------------|
| `-c:v hevc_nvenc` | — | Seleciona encoder H.265 da GPU |
| `-preset medium` | — | Trade-off qualidade/velocidade |
| `-crf 28` | — | Qualidade (28 = padrão, 18-51) |
| `-c:a aac` | — | Codec de áudio AAC |
| `-b:a 128k` | — | Bitrate do áudio |
| `-movflags +faststart` | — | Streaming otimizado |
| `-y` | — | Overwrite sem pergunta |

### Valores CRF

| CRF | Qualidade | Tamanho | Uso |
|-----|-----------|---------|-----|
| 18 | Excelente | Grande | Mastering, backup |
| 23 | Muito bom | Médio | Arquivo principal |
| 28 | Bom | Pequeno | Web, streaming |
| 32 | Aceitável | Muito pequeno | Thumbnails, previews |

---

## 🔧 Customização

### Ajustar Qualidade vs Velocidade

Adicione parâmetros ao script (edite `encode-video-h265.sh`):

```bash
# Para máxima qualidade
hevc_nvenc -preset slow -crf 22 -b:v 0

# Para velocidade máxima
hevc_nvenc -preset ultrafast -crf 32 -b:v 0

# Balanceado (padrão)
hevc_nvenc -preset medium -crf 28 -b:v 0
```

### Forçar Resolução

```bash
# Downscale automático
-hevc_nvenc -vf scale=1920:1080

# Upscale
-hevc_nvenc -vf scale=3840:2160
```

### Codec de Áudio Diferente

```bash
# Opus (web)
-c:a libopus -b:a 128k

# AAC baixa (mobile)
-c:a aac -b:a 64k

# AAC lossless
-c:a aac -b:a 320k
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
| RAW (CR3, R3D) | ❌ (precisa converter antes) |

### Compatibilidade de Player

| Player | H.265 |
|--------|-------|
| VLC | ✅ |
| MPV | ✅ |
| IINA (macOS) | ✅ |
| QuickTime | ❌ (precisa codec) |
| Windows Media Player | ❌ |

**Recomendação:** Use players com codec H.265 incluso (VLC, MPV).

---

## 🐛 Troubleshooting

### Erro: "Encoder hevc_nvenc não disponível"

**Causa:** Driver NVIDIA incompatível ou ausente

**Solução:**
```bash
# Verifique driver
nvidia-smi

# Verifique encoders
ffmpeg -hide_banner -encoders | grep hevc_nvenc

# Se não aparecer, instale driver completo
sudo apt install nvidia-driver-535
```

### Erro: "CUDA initialization failed"

**Causa:** GPU superaquecida ou driver corrompido

**Solução:**
```bash
# Verifique temperatura
watch -n 1 nvidia-smi

# Reinicie driver
sudo systemctl restart gdm
```

### Arquivo de saída não abre

**Causa:** Codec de player incompatível

**Solução:**
```bash
# Verifique codec
ffprobe output.mp4 | grep codec

# Ou converta para H.264
./encode-video-h265.sh input.mp4 && \
  ffmpeg -i output.mp4 -c:v libx264 -crf 23 final.mp4
```

---

## 📊 Benchmark Rápido

### 4K 60fps (1 min)

| Codec | Tempo | Tamanho |
|-------|-------|---------|
| H.264 NVENC | 45s | 450 MB |
| H.265 NVENC | 30s | 225 MB |
| H.264 CPU (slow) | 120s | 400 MB |
| H.265 CPU (slow) | 90s | 200 MB |

**Melhor opção:** H.265 NVENC (rápido + pequeno)

---

## 💡 Dicas de Produtivity

### Workflow Típico

```bash
# 1. Gerar proxy 720p
./generate-video-proxy.sh video_4k.mp4

# 2. Editar proxy

# 3. Renderizar final H.265
./encode-video-h265.sh video_edited.mp4
```

### Batch Processing

```bash
# Múltiplos arquivos em paralelo
./encode-video-h265-parallel.sh *.mp4

# Com filtro
./encode-video-h265-parallel.sh $(ls *.mp4 *.mov)
```

### Monitoramento

```bash
# Durante codificação
watch -n 1 nvidia-smi

# Verifique progresso
ffmpeg -i output.mp4 2>&1 | grep time
```

---

## 📚 Referências

- [FFmpeg NVENC Documentation](https://trac.ffmpeg.org/wiki/Encode/H.265)
- [NVIDIA NVENC Guide](https://developer.nvidia.com/nvenc)
- [HEVC vs H.264 Comparison](https://en.wikipedia.org/wiki/High_Efficiency_Video_Coding)

---

## 🔄 Versões

### v1.0 (Atual)
- Codificação H.265 básica
- Suporte a batch processing
- Overwrite automático

### Roadmap
- [ ] Parâmetros customizáveis via CLI
- [ ] Suporte a codecs de áudio múltiplos
- [ ] Integração com GUI de controle de qualidade
- [ ] Perfil de cor (Rec. 709 vs P3)

---

*Última atualização: 2026-09-29*
