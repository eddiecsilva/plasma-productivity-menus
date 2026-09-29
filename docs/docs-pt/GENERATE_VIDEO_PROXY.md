# Generate Video Proxy

Script para gerar arquivos proxy (proxy files) de baixa resolucao para edicao fluida em NLEs.

---

## 📌 Visao Geral

**O que faz:** Gera arquivos proxy de baixa resolucao a partir de videos de alta qualidade para edicao fluida em sistemas com hardware limitado.

**Quando usar:**
- Arquivos 4K/8K em sistemas limitados
- Arquivos grandes sem SSD rapido
- Arquivos para multiplas utilizadores
- Arquivos de preview
- Arquivos para colaboracao remota

**Formatos de entrada:**
- MP4, MOV, MKV, AVI, WVM
- Qualquer video HD/4K/8K

**Formato de saida:**
- MP4 proxy 720p/1080p
- Pasta 'proxy/' no mesmo diretorio

---

## 🚀 Uso Basico

### Via Dolphin (Recomendado)

1. Selecione arquivo de video
2. Clique direito → Creator Toolkit → Generate Video Proxy
3. Aguarda conclusao

### Via Terminal

```bash
# Gerar proxy padrao (720p)
./generate-video-proxy.sh video_4k.mp4

# Gerar proxy 1080p
./generate-video-proxy.sh video_4k.mp4 -r 1080

# Gerar proxy customizado
./generate-video-proxy.sh video_4k.mp4 -r 480 -crf 28
```

**Saida:** `proxy/video_proxy.mp4` (720p ou customizado)

---

## ⚙️ Parametros Tecnicos

### FFmpeg Command (Internal)

```bash
ffmpeg -i "$input" \
  -vf "scale=trunc(iw/2)*2:trunc(ih/2)*2" \
  -c:v libx264 \
  -preset ultrafast \
  -crf 28 \
  "$output"
```

### Parâmetros Explicados

| Parâmetro | Valor | Significado |
|-----------|-------|-------------|
| `-vf scale` | — | Reduz resolucao |
| `trunc(iw/2)*2` | — | Reduz largura 50% |
| `-c:v libx264` | — | Codec H.264 rapido |
| `-preset ultrafast` | — | Velocidade maxima |
| `-crf 28` | 28 | Qualidade baixa para tamanho |

### Resolucoes de Proxy

| Tipo | Resolucao | Reducao | Uso |
|------|-----------|---------|-----|
| 720p (padrao) | 1280×720 | 4K→720p | Padrao |
| 1080p | 1920×1080 | 4K→1080p | Sistemas medios |
| 480p | 854×480 | 4K→480p | Sistemas limitados |
| Custom | Custom | Custom | Necessidade especifica |

### Presets de Performance

| Preset | Qualidade | Velocidade | Uso |
|--------|-----------|------------|-----|
| `ultrafast` (padrao) | Baixa | Maxima | Proxy |
| `fast` | Media | Alta | Proxy |
| `medium` | Media | Media | Preview |
| `slow` | Alta | Lenta | Master |

### Especificacoes Tecnicas

| Propriedade | Valor |
|-------------|-------|
| Codec | H.264 (libx264) |
| Preset | ultrafast |
| CRF | 28 (baixa qualidade) |
| Audio | Copia ou downsample |

---

## 🔧 Customizacao

### Ajustar Resolucao

Edite o script e altere a escala:

```bash
# Reducao 50% (padrao)
scale=trunc(iw/2)*2:trunc(ih/2)*2

# Reducao 66% (1080p de 4K)
scale=trunc(iw*2/3)*2:trunc(ih*2/3)*2

# Reducao 75% (480p de 4K)
scale=trunc(iw*3/4)*2:trunc(ih*3/4)*2
```

### Mudar Codec

```bash
# H.264 padrao
-c:v libx264

# H.265 (menor, mas mais lento)
-c:v h265_nvenc

# Prores (para Apple)
-c:v libx265
```

### Ajustar Preset

```bash
# Velocidade maxima (padrao)
-preset ultrafast

# Balanceado
-preset fast

# Qualidade melhor
-preset medium
```

### Ajustar CRF

```bash
# Qualidade proxy (padrao)
-crf 28

# Qualidade preview
-crf 23

# Qualidade master
-crf 18
```

### Downsample Audio

```bash
# Reduzir sample rate
-ar 44100

# Mono para reduzir
-ac 1

# Copia do original
-c:a copy
```

### Organizar por Resolucao

```bash
# Organizar por resolucao de entrada
mkdir proxy_4k
mkdir proxy_1080p
mkdir proxy_720p
```

### Processar em Lote com FFmpeg

```bash
# Batch proxy generation
for video in *.mp4; do
    ffmpeg -i "$video" \
      -vf "scale=trunc(iw/2)*2:trunc(ih/2)*2" \
      -c:v libx264 -preset ultrafast -crf 28 \
      -c:a copy \
      "${video%.mp4}_proxy.mp4"
done
```

---

## ⚠️ Limitacoes

### Qualidade

| Item | Limitacao |
|------|-----------|
| Resolucao | Maximo 720p (padrao) |
| Qualidade | Baixa para tamanho |
| Artefatos | Possiveis em cenas complexas |
| HDR | Downsample para SDR |
| 10-bit | Downsample para 8-bit |

### Performance

| Item | Limitacao |
|------|-----------|
| Velocidade | Muito rapida |
| Storage | Baixo uso |
| RAM | Baixo consumo |

### Sistema

| Item | Limitacao |
|------|-----------|
| CPU | Qualquer CPU |
| GPU | Nao requerido |
| RAM | 512MB minimo |

---

## 🐛 Troubleshooting

### Proxy muito pequeno

**Causa:** CRF muito alto ou preset muito rapido

**Solucao:**
```bash
# Aumentar qualidade
-crf 23

# Ou usar preset mais lento
-preset fast
```

### Proxy nao reproduzivel

**Causa:** Codec ou parametro invalido

**Solucao:**
```bash
# Verificar parametros
ffprobe proxy_video.mp4

# Converter com parametros padrao
ffmpeg -i input.mp4 -c:v libx264 -crf 23 proxy.mp4
```

### Proxy com artefatos visuais

**Causa:** Reducao excessiva ou cena complexa

**Solucao:**
```bash
# Usar H.265 para melhor compressao
-c:v h265_nvenc

# Ou aumentar resolucao
scale=trunc(iw*3/4)*2:trunc(ih*3/4)*2
```

---

## 💡 Dicas de Productivity

### Workflow Proxy (4K→720p)

```bash
# 1. Gerar proxy
./generate-video-proxy.sh video_4k.mp4

# 2. Editar com proxy
# (Edicao fluida em NLE)

# 3. Gerar proxy novamente para 1080p
./generate-video-proxy.sh video_4k.mp4 -r 1080

# 4. Editar com melhor qualidade
# 5. Renderizar master original
```

### Workflow Proxy/Original

```bash
# 1. Gerar proxy
./generate-video-proxy.sh video_4k.mp4

# 2. Editar com proxy em Premiere/Davinci
# 3. Linkar para original na renderizacao
# 4. Exportar master em qualidade maxima
```

### Comparar Tamanhos

```bash
# Original
ls -lh video_4k.mp4

# Proxy
ls -lh proxy/video_proxy.mp4

# Reducao
echo "Reducao: $(ls -lh video_4k.mp4 | awk '{print $5}') → $(ls -lh proxy/video_proxy.mp4 | awk '{print $5}')"
```

### Batch Processing

```bash
# Gerar proxy para todos os videos
for video in *_4K.mp4; do
    ./generate-video-proxy.sh "$video"
done
```

---

## 📚 Referencias

- [Video Proxy Workflow](https://www.filmage.co/video-proxy)
- [FFmpeg Scaling Filters](https://ffmpeg.org/ffmpeg-filters.html#scale)
- [NLE Proxy Systems](https://www.adobe.com/creativecloud/premiere-pro/whats-new/premiere-pro-2024.html)

---

## 🔄 Versoes

### v1.0 (Atual)
- Geracao de proxy H.264
- Resolucoes configuraveis
- Workflow automatico

### Roadmap
- [ ] Proxy 1080p automatico
- [ ] Proxy por NLE (Premiere, Davinci)
- [ ] Workflow Proxy/Original
- [ ] Proxy H.265 para melhor compressao

---

*Ultima atualizacao: 2026-09-29*