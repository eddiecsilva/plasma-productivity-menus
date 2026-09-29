# Geração de Vídeo Proxy

Script para criar arquivos proxy de baixa resolução para edição suave.

---

## 📌 Visão Geral

**O que faz:** Cria cópias de vídeo com resolução reduzida para edição fluida em softwares de pós-produção.

**Quando usar:**
- Vídeos 4K/8K que travam o software de edição
- Arquivos de tiro RAW (Arri, RED, Alexa)
- Workflows com múltiplos clipes longos
- Computadores com RAM limitada

**Benefícios:**
- 10-50x menor consumo de RAM
- Edição 5-10x mais rápida
- Menor aquecimento do sistema

---

## 🚀 Uso Básico

### Via Dolphin (Recomendado)

1. Selecione um ou mais arquivos de vídeo
2. Clique direito → **Creator Toolkit** → **Generate Video Proxy**
3. Aguarda conclusão

### Via Terminal

```bash
# Gerar proxy para um arquivo
./generate-video-proxy.sh video_4k.mp4

# Gerar múltiplos proxies
./generate-video-proxy.sh take1.mp4 take2.mov take3.mkv
```

**Saída:** `video_720p.mp4` (resolução reduzida)

---

## ⚙️ Configurações Padrão

### Resolução

| Entrada | Proxy | Redução |
|---------|-------|---------|
| 4K (3840×2160) | 1080p (1920×1080) | 4x menor |
| 4K (3840×2160) | 720p (1280×720) | 16x menor |
| 8K (7680×4320) | 4K (3840×2160) | 4x menor |
| 1080p (1920×1080) | 720p (1280×720) | 4x menor |

### Taxa de Quadros

| Entrada | Proxy |
|---------|-------|
| 60fps | 30fps |
| 50fps | 25fps |
| 30fps | 30fps |
| 24fps | 24fps |

### Codec

- **Formato:** MP4
- **Codec:** H.264 (compatibilidade máxima)
- **Bitrate:** 10Mbps (padrão)
- **Áudio:** AAC 128kbps

---

## 🔧 Customização

### Ajustar Resolução

Edite `generate-video-proxy.sh`:

```bash
# Resolução máxima do proxy
MAX_WIDTH=1920  # 1080p
MAX_HEIGHT=1080

# Ou 720p
MAX_WIDTH=1280
MAX_HEIGHT=720
```

### Ajustar Bitrate

```bash
# Mais qualidade
-c:v libx264 -crf 20

# Mais compacto
-c:v libx264 -crf 28
```

### Forçar Taxa de Quadros

```bash
# Sem redução de FPS
-r:v 0

# Forçar 30fps independentemente
-r:v 30
```

### Output Folder Personalizado

```bash
# Padrão: pasta do vídeo original
# Customizado:
mkdir -p "$PROXY_FOLDER"
```

---

## 📊 Exemplos de Redução

### 4K 60fps → 1080p 30fps

| Parâmetro | Original | Proxy | Redução |
|-----------|----------|-------|---------|
| Resolução | 3840×2160 | 1920×1080 | 4x |
| FPS | 60 | 30 | 2x |
| Bitrate | 100Mbps | 10Mbps | 10x |
| **Total** | | | **80x menor** |

### 8K RAW → 4K Proxy

| Parâmetro | Original (RED) | Proxy (MP4) | Redução |
|-----------|----------------|-------------|---------|
| Resolução | 8192×4320 | 3840×2160 | 4x |
| Formato | RAW (32bit) | H.264 (8bit) | 32x |
| **Total** | | | **128x menor** |

---

## 🔄 Workflows Comuns

### Workflow 1: Documentário 4K

```bash
# 1. Importar 4K no software de edição
# 2. Gerar proxies 720p
./generate-video-proxy-parallel.sh *.mp4

# 3. Editar com proxies (1080 RAM → 180 RAM)

# 4. Exportar final 4K (renderização)
```

### Workflow 2: Gravação de Produto

```bash
# 1. Gerar proxy 720p (edição rápida)
./generate-video-proxy.sh product_4k.mp4

# 2. Editar em 1080p

# 3. Renderizar final 4K
./encode-video-h265.sh product_final.mp4
```

### Workflow 3: Múltiplos Takes

```bash
# 1. Gerar proxy para todos os takes
./generate-video-proxy-parallel.sh take_*.mp4

# 2. Selecionar takes no editor
# 3. Gerar novo proxy do editado
./generate-video-proxy.sh edited_sequence.mp4

# 4. Renderizar final
```

---

## ⚠️ Considerações

### Quando NÃO Usar Proxies

❌ **Não usar quando:**
- Vídeos já 720p ou menor
- Sistema com 32GB+ RAM
- Software com aceleração de hardware
- Gravação final (mastering)
- Motion muito rápido (action, sports)

### Perda de Qualidade

**Proxy → Renderização:**
- Proxy 720p → Final 4K: **Sem perda** (renderização usa original)
- Proxy → Exportação direta: **Perda de qualidade**

**Sempre renderize a partir do original, não do proxy!**

---

## 🐛 Troubleshooting

### Arquivo proxy não abre no editor

**Causa:** Codec incompatível

**Solução:**
```bash
# Verifique codec
ffprobe proxy.mp4 | grep codec

# Converta para formato do editor
ffmpeg -i proxy.mp4 -c:v libx264 -crf 23 proxy_v2.mp4
```

### Proxy muito lento

**Causa:** Bitrate alto ou resolução inadequada

**Solução:**
```bash
# Reduza bitrate
-c:v libx264 -crf 28

# Ou reduza resolução
-scale 1280:720
```

### Múltiplos proxies falham

**Causa:** Memória insuficiente

**Solução:**
```bash
# Reduza paralelismo
# De: -j 4
# Para: -j 1 ou -j 2
```

---

## 📝 Exemplo de Uso no Dolphin

1. **Selecione 5 vídeos 4K** (30GB total)
2. **Clique direito** → **Creator Toolkit**
3. Escolha **Generate Video Proxy**
4. **Aguarde** (5-10 minutos)

**Resultado:**
- 5 arquivos 720p (800MB total)
- 39x menor armazenamento
- 40x menos RAM em uso

---

## 📚 Referências

- [Proxy Workflow Best Practices](https://www.blackmagicdesign.com/support/articles/10661)
- [DaVinci Resolve Proxy Guide](https://www.blackmagicdesign.com/support/articles/10952)
- [Premiere Pro Proxies](https://helpx.adobe.com/premiere-pro/using/creating-and-managing-proxies.html)

---

## 🔄 Versões

### v1.0 (Atual)
- Geração proxy 720p/1080p
- Paralelismo automático
- Detecção automática de resolução

### Roadmap
- [ ] Presets de qualidade (low, medium, high)
- [ ] Proxy de áudio (downsample)
- [ ] Proxy de metadados (timecode, take info)
- [ ] Auto-removal de proxies antigos

---

*Última atualização: 2026-09-29*
