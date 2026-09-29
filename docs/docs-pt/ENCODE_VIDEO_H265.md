# Encode Video H.265

Script para codificar vídeo em H.265/HEVC com NVENC para alta eficiência.

---

## 📌 Visão Geral

**O que faz:** Codifica vídeo em H.265 (HEVC) usando NVENC (NVIDIA encoder) com alta compressão e qualidade.

**Quando usar:**
- Masterização 4K/8K
- Archivos para streaming (YouTube, Vimeo)
- Archivos de entrega final
- Archivos de backup compacto

**Formatos de entrada:**
- Qualquer vídeo com codec de vídeo
- Arquivos com múltiplas trilhas

**Formato de saída:**
- MP4 com H.265/HEVC
- Arquivo até 50% menor que H.264

---

## 🚀 Uso Básico

### Via Dolphin (Recomendado)

1. Selecione arquivo de vídeo
2. Clique direito → **Creator Toolkit** → **Encode Video H.265**
3. Aguarda conclusão

### Via Terminal

```bash
# Codificar com qualidade padrão
./encode-video-h265.sh video_4k.mp4

# Codificar com bitrate alvo
./encode-video-h265.sh video_4k.mp4 --crf 23

# Codificar em pasta específica
./encode-video-h265.sh video_4k.mp4 -o /entregas/
```

**Saída:** `video_origem.mp4` (H.265 codificado)

---

## ⚙️ Parâmetros Técnicos

### FFmpeg Command (Internal)

```bash
ffmpeg -i "$input" \
  -c:v h265_nvenc \
  -preset p4 \
  -crf 23 \
  "$output"
```

### Parâmetros Explicados

| Parâmetro | Valor | Significado |
|-----------|-------|-------------|
| `-c:v h265_nvenc` | — | NVIDIA HEVC encoder |
| `-preset p4` | p4 | Qualidade/velocidade balanceado |
| `-crf 23` | 23 | Constant Rate Factor (20-28) |

### Presets NVENC

| Preset | Qualidade | Velocidade | Uso |
|--------|-----------|------------|-----|
| `p0` | Máxima | Muito lenta | Masterização |
| `p1` | Alta | Lenta | Backup |
| `p2` | Média | Normal | Padrão |
| `p3` | Média | Rápida | Delivery |
| `p4` | Média | Muito rápida | Streaming |

### CRF H.265

| CRF | Qualidade | Tamanho | Uso |
|-----|-----------|---------|-----|
| 18-20 | Excelente | Grande | Masterização |
| 21-23 | Boa | Médio | Padrão |
| 24-26 | Aceitável | Pequeno | Delivery |
| 27-28 | Inferior | Mínimo | Streaming |

---

## 🔧 Customização

### Ajustar Qualidade

Edite o script e altere CRF:

```bash
# Masterização (qualidade máxima)
-crf 20

# Qualidade padrão
-crf 23

# Streaming (menor tamanho)
-crf 28
```

### Ajustar Preset

```bash
# Qualidade máxima
-preset p0

# Balanceado
-preset p2

# Velocidade máxima
-preset p5
```

### Alterar B-frames

```bash
# B-frames para melhor qualidade
-bframes 4

# Sem B-frames (compatibilidade)
-bframes 0
```

### Suporte a HDR/10-bit

```bash
# HDR10
-colorspace bt2020nc
-transfer HLG
-primary bt2020

# 10-bit
-pixel_format nv12
```

### Customizar Nome de Saída

```bash
# Padrão
output="$input.mp4"

# Com timestamp
output="$input_$(date +%Y%m%d_%H%M%S).mp4"

# Com qualidade
output="h265_quality_1080p.mp4"
```

### Processar em Lote com FFmpeg

```bash
# Batch com CRF fixo
for video in *.mp4; do
    ffmpeg -i "$video" -c:v h265_nvenc -preset p3 -crf 23 \
      -c:a copy "${video%.mp4}_h265.mp4"
done
```

---

## ⚠️ Limitações

### Hardware

| Item | Requerimento |
|------|--------------|
| GPU | NVIDIA GTX 1060 ou superior |
| Driver | 470.57.07 ou superior |
| CUDA | 10.0 ou superior |
| VRAM | 4GB mínimo |

### Compatibilidade

| Plataforma | Suporte |
|------------|---------|
| NVIDIA GPU | ✅ NVENC |
| AMD GPU | ❌ Não suportado |
| Intel GPU | ❌ Não suportado |
| CPU encoding | ⚠️ x265 (lento) |

### Especificações

| Item | Limitação |
|------|-----------|
| Resolução | Até 8K (7680×4320) |
| FPS | Até 120 |
| HDR | Suportado (HDR10, HLG) |
| Audio | Copia do original |

---

## 🐛 Troubleshooting

### Erro: "h265_nvenc not found"

**Causa:** Driver NVIDIA desatualizado

**Solução:**
```bash
# Verificar driver
nvidia-smi

# Atualizar driver
sudo apt install nvidia-driver-535

# Verificar CUDA
nvcc --version
```

### Erro: "Invalid argument"

**Causa:** Argumento inválido para NVENC

**Solução:**
```bash
# Verificar parâmetros válidos
ffmpeg -encoders

# Verificar presets
ffmpeg -h encoder=h265_nvenc
```

### Arquivo não reproduzível

**Causa:** Codec não suportado pelo player

**Solução:**
```bash
# Converter para H.264
-c:v h264_nvenc

# Ou usar CPU encoding
-c:v libx265 -preset medium
```

### Erro de memória

**Causa:** VRAM insuficiente

**Solução:**
```bash
# Reduzir resolução
-s 1920:1080

# Ou usar preset mais leve
-preset p5
```

---

## 💡 Dicas de Productivity

### Workflow Streaming

```bash
# 1. Codificar master H.265
./encode-video-h265.sh video_4k.mp4 -crf 20

# 2. Criar versão streaming
./encode-video-h265.sh video_4k.mp4 -crf 28

# 3. Subir para plataforma
```

### Comparar com H.264

```bash
# Codificar H.264
./encode-video-h265.sh video.mp4 -c:v h264_nvenc

# Comparar tamanhos
ls -lh video_h265.mp4 video_h264.mp4
```

### Batch Processing 4K

```bash
# Processar múltiplos arquivos 4K
for video in *_4K.mp4; do
    ./encode-video-h265.sh "$video" -crf 21
done
```

### Monitoramento de Progresso

```bash
# Verificar tamanho final
ls -lh video_h265.mp4

# Verificar bitrate
ffprobe video_h265.mp4 -select_streams v:0 \
  -show_entries stream=avg_bitrate
```

---

## 📚 Referências

- [H.265/HEVC Specification](https://www.ffmpeg.org/h265.html)
- [NVENC Documentation](https://docs.nvidia.com/deploy/nvenc-encoder-api/)
- [HEVC Quality Guide](https://www.ffmpeg.org/h265_nvenc.html)

---

## 🔄 Versões

### v1.0 (Atual)
- Codificação H.265 NVENC
- Controle de qualidade CRF
- Presets configuráveis

### Roadmap
- [ ] Suporte a AMD AMF
- [ ] Intel QSV encoding
- [ ] Comparativo automático
- [ ] Suporte a AV1

---

*Última atualização: 2026-09-29*