# Workflows de Pós-Produção

Guia completo para fluxos de trabalho de vídeo usando o **Creator Toolkit**.

---

## 📋 Índice

1. [Workflow Padrão: Proxy → Editar → Renderizar](#workflow-padrão-proxy-editar-renderizar)
2. [Codificação com H.265 (CUDA)](#codificação-com-h265-cuda)
3. [Otimização de GPU](#otimização-de-gpu)
4. [Áudio em Alta Qualidade](#áudio-em-alta-qualidade)
5. [Exemplos Práticos](#exemplos-práticos)

---

## Workflow Padrão: Proxy → Editar → Renderizar

### Passo 1: Gerar Proxies (Arquivos Leves para Edição)

**Problema:** Arquivos 4K/8K pesados travam softwares de edição comuns.

**Solução:** Use proxies H.265 de baixa resolução para edição suave.

```bash
# No Dolphin, selecione seus vídeos e clique:
# Creator Toolkit → Generate Video Proxy
```

**O que acontece:**
- Cria arquivos `.mp4` com resolução reduzida (ex: 4K → 720p)
- Usa `-crf 28` para qualidade aceitável
- Preserva estrutura de pastas original

**Resultado:**
```
projetos/
├── raw/              # Vídeos originais (não tocar aqui)
│   ├── take1_4k.mp4
│   └── take2_4k.mp4
├── proxies/          # Criado pelo script
│   ├── take1_720p.mp4
│   └── take2_720p.mp4
└── exports/          # Renderizações finais
```

---

### Passo 2: Editar com Proxies

**Dica:** Importe os proxies no software de edição (DaVinci, Premiere, etc.), não os originais.

---

### Passo 3: Renderizar com H.265 (CUDA)

```bash
# No Dolphin, selecione o vídeo editado e clique:
# Creator Toolkit → Encode Video to H.265 (CUDA)
```

**O que acontece:**
- Usa GPU NVIDIA NVENC para codificação acelerada
- Formato H.265 (HEVC) - 50% menor que H.264
- Preserva qualidade original

**Resultado:** Arquivo final leve com qualidade cinema.

---

## Codificação com H.265 (CUDA)

### Quando usar

✅ **Ideal para:**
- Archivos 4K/8K
- Necessidade de compressão agressiva
- GPU NVIDIA com NVENC
- Armazenamento limitado

❌ **Não usar quando:**
- GPU AMD/Intel
- Compatibilidade crítica (alguns players não leem H.265)
- Arquivos já pequenos (H.264 pode ser melhor)

---

### Parâmetros Técnicos

O script usa automaticamente:
```bash
ffmpeg -i input.mp4 -c:v hevc_nvenc -crf 28 -preset slow output.mp4
```

**Parâmetros chave:**
- `-c:v hevc_nvenc`: Encoder H.265 da GPU
- `-crf 28`: Qualidade (18=melhor, 28=padrão, 38=pior)
- `-preset slow`: Trade-off qualidade/velocidade

**Velocidades:**
| Preset | Qualidade | Velocidade |
|--------|-----------|------------|
| slow   | ⭐⭐⭐⭐⭐    | 🐌         |
| medium | ⭐⭐⭐⭐     | 🐢         |
| fast   | ⭐⭐⭐      | 🐇         |

---

### Batch Processing

Para múltiplos arquivos:

```bash
# No Dolphin, selecione vários vídeos
# Creator Toolkit → Encode Video to H.265 (CUDA) [Parallel]
```

**Atenção:** O modo paralelo usa 2 processos simultaneamente. Monitore:
- Uso de GPU (nvidia-smi)
- Temperatura da GPU
- Espaço em disco

---

## Otimização de GPU

### Verificar Suporte NVENC

```bash
# Verifica se seu driver suporta NVENC
nvidia-smi

# Verifica encoders disponíveis no FFmpeg
ffmpeg -hide_banner -encoders | grep -E 'hevc_nvenc|h264_nvenc'
```

### Aceleração Decodificação + Codificação

Para workflows completos:
```bash
ffmpeg -hwaccel cuda -i input.mp4 \
  -c:v hevc_nvenc -crf 28 output.mp4
```

- `-hwaccel cuda`: Decodificação acelerada
- `-c:v hevc_nvenc`: Codificação acelerada

**Resultado:** Redução de 60-80% no tempo de processamento.

---

### Monitoramento em Tempo Real

Durante codificação, monitore:

```bash
# Abra em outra janela
watch -n 1 nvidia-smi

# Ou use ferramentas dedicadas
gpustat
```

**Sinais de gargalo:**
- GPU >95% ocupada → Reduza `-j` no paralelismo
- Memória VRAM esgotada → Aumente `-r` (resolução proxy)
- CPU 100% → Aumente threads do FFmpeg

---

## Áudio em Alta Qualidade

### Conversão para ALAC (Apple Lossless)

**Quando usar:**
- Arquivos para macOS/iOS
- Mastering final
- Arquivos de backup

```bash
# No Dolphin, selecione arquivos de vídeo/áudio
# Creator Toolkit → Encode Audio to ALAC
```

**O que acontece:**
- Extrai áudio
- Codifica como ALAC (lossless)
- Mantém metadados ID3

### Extração para MP3 (Distribuição)

```bash
# No Dolphin
# Creator Toolkit → Extract Audio to MP3
```

**Configuração automática:**
- Bitrate: 320kbps (lossy de alta qualidade)
- ID3 tags preservados
- Nome: `título-artist.mp3`

### PCM sem Compressão (Mastering)

```bash
# No Dolphin
# Creator Toolkit → Extract Audio to PCM
```

**Formato:** WAV 24-bit/48kHz (padrão profissional)

---

## Exemplos Práticos

### Exemplo 1: Documentário 4K

**Entrada:** 5 vídeos 4K RAW (150GB total)

```bash
# 1. Gerar proxies 720p
#    → 5 arquivos × 2GB = 10GB (15x menor!)

# 2. Editar com proxies em DaVinci Resolve

# 3. Renderizar final H.265
#    → 1 arquivo 4K 60fps = 8GB
#    (sem NVENC: 2h, com: 8min)
```

**Economia:** 140GB de armazenamento, 152min de tempo renderizando.

---

### Exemplo 2: Podcast com B-Rolls

**Entrada:**
- Áudio principal: WAV 24-bit
- 10 vídeos B-roll 1080p

```bash
# 1. Extrair áudio para MP3
#    → Distribuição em plataformas

# 2. Converter vídeos para H.265
#    → Arquivos finais para web

# 3. Extrair áudio para ALAC
#    → Mastering de backup
```

---

### Exemplo 3: Workflow Comercial Rápido

**Entrada:** Gravação de produto 4K

```bash
# 1. Proxy 720p (edição rápida)
# 2. Editar com 30fps (em vez de 60fps original)
# 3. Renderizar H.265 CRF 25 (qualidade premium)
```

**Resultado:** Entrega em 1 hora em vez de 8.

---

## Dicas de Produtividade

### Atalhos no Dolphin

1. **Seleção inteligente:** `Ctrl+A` para selecionar todos os vídeos
2. **Filtros:** `Ctrl+H` → filter: `*.mp4 *.mov *.m4v`
3. **Drag & Drop:** Arraste arquivos entre pastas durante o workflow

### Scripts Personalizados

Adicione à sua workflow:

```bash
# ~/.local/bin/creator-workflow
#!/bin/bash

# 1. Gerar proxy
cd "$1"
~/plasma-productivity-menus/generate-video-proxy-parallel.sh *.mp4

# 2. Renderizar
~/plasma-productivity-menus/encode-video-h265-parallel.sh *.mp4
```

---

## Solução de Problemas

### "Codificação muito lenta"

**Causas:**
- NVENC não detectado
- GPU superaquecida
- Muitos processos paralelos

**Solução:**
```bash
# Verifique NVENC
ffmpeg -hide_banner -encoders | grep hevc_nvenc

# Reduza paralelismo
# De: encode-video-h265-parallel.sh
# Para: encode-video-h265.sh
```

### "Arquivo corrompido após codificação"

**Causas:**
- Disk full durante encoding
- Memória VRAM insuficiente
- Interrupção abrupta

**Solução:**
```bash
# Verifique espaço
df -h /

# Use preset mais conservador
# Adicione -preset veryslow ao comando
```

### "Áudio dessincronizado"

**Causa:** Taxa de amostragem incorreta

**Solução:**
```bash
# Forçar taxa específica
ffmpeg -i input.mp4 \
  -ar 48000 -ac 2 \
  -c:a alac output.m4a
```

---

## Recursos Adicionais

### Conversão de Imagens

```bash
# No Dolphin
# Creator Toolkit → Convert PNG to JPEG (Optimized)
```

**Otimização automática:**
- Redução de qualidade (85%)
- Remoção de metadados
- Downsampling automático

### Estrutura de Projeto

```bash
# No Dolphin (vazio)
# Creator Toolkit → Create Project Structure
```

**Cria:**
```
meu-projeto/
├── raw/
├── proxies/
├── exports/
├── audio/
├── project/
└── README.md
```

---

## Próximos Passos

- [ ] Documentar workflows para cada categoria (áudio, vídeo, imagem)
- [ ] Criar exemplos passo a passo para cada script
- [ ] Adicionar scripts de workflow completo (bash one-liners)
- [ ] Criar cheatsheet de atalhos do Dolphin
- [ ] Documentar troubleshooting detalhado

---

*Última atualização: 2026*
