# Export Focus Frames

Script para extrair frames focados de vídeo em intervalos regulares (todos os 2 segundos).

---

## 📌 Visão Geral

**O que faz:** Extrai múltiplos frames de vídeo em imagens PNG, espaçados uniformemente (padrão: a cada 2 segundos).

**Quando usar:**
- Preview visual de longos vídeos
- Thumbnails para seleção
- Storyboards rápidos
- Análise de conteúdo
- Extração de keyframes

**Formatos de entrada:**
- MP4, MOV, MKV, AVI, qualquer vídeo

**Formato de saída:**
- PNG (qualidade máxima)
- Pasta 'frames/' no mesmo diretório

---

## 🚀 Uso Básico

### Via Dolphin (Recomendado)

1. Selecione arquivo de vídeo
2. Clique direito → **Creator Toolkit** → **Export Focus Frames**
3. Aguarda conclusão

### Via Terminal

```bash
# Extrair frames padrão (a cada 2s)
./export-focus-frames.sh video.mp4

# Extrair com intervalo customizado (a cada 5s)
./export-focus-frames.sh video.mp4 --interval 5

# Extrair frames específicos
./export-focus-frames.sh video.mp4 --start 10 --end 100
```

**Saída:** `frames/frame_0001.png`, `frames/frame_0002.png`, etc.

---

## ⚙️ Parâmetros Técnicos

### FFmpeg Command (Internal)

```bash
ffmpeg -i "$input" \
  -vf "select='not(mod(n\,${interval}))'" \
  -frames:v 1 \
  -q:v 2 \
  "$output"
```

### Parâmetros Explicados

| Parâmetro | Valor | Significado |
|-----------|-------|-------------|
| `-vf select` | — | Seleciona frames específicos |
| `not(mod(n,${interval}))` | — | Filtra por intervalo |
| `-frames:v 1` | — | 1 frame por loop |
| `-q:v 2` | — | Qualidade máxima (LQ 2) |

### Intervalos de Extração

| Intervalo | Uso |
|-----------|-----|
| 1s (padrão) | Previews detalhados |
| 2s (padrão) | Thumbnails gerais |
| 5s | Storyboards |
| 10s | Resumos |
| 30s | Áreas grandes |

### Qualidade de Saída

| Parâmetro | Valor | Qualidade |
|-----------|-------|-----------|
| `-q:v 2` | LQ 2 | Máxima (32-bit) |
| `-q:v 5` | LQ 5 | Alta (24-bit) |
| `-q:v 8` | LQ 8 | Padrão (JPEG) |

### Especificações Técnicas

| Propriedade | Valor |
|-------------|-------|
| Formato | PNG |
| Bits | 24-bit (RGB) |
| Transparência | Suportada |
| Metadados | Timestamp |

---

## 🔧 Customização

### Ajustar Intervalo

Edite o script e altere o intervalo:

```bash
# Intervalo padrão: 2 segundos
interval=2

# Intervalo menor (mais frames)
interval=1

# Intervalo maior (menos frames)
interval=5
```

### Mudar Pasta de Saída

```bash
# Pasta padrão
mkdir -p frames/

# Pasta customizada
mkdir -p thumbnails/

# Pasta com data
mkdir -p "$(date +%Y%m%d)/frames/"
```

### Adicionar Números de Frame

```bash
# Prefixo numérico
printf "frames/frame_%04d.png" $frame_num

# Prefixo timestamp
printf "frames/frame_%s.png" "$(date -d @$timestamp +%H%M%S)"
```

### Extrair Frames Específicos

```bash
# Intervalo customizado por seção
ffmpeg -i input.mp4 \
  -vf "select='not(mod(n\,2))'" \
  -frames:v 1 frame1.png

ffmpeg -i input.mp4 \
  -vf "select='gte(t\,10) and lt(t\,30)'" \
  -interval 5 frame2.png
```

### Filtrar por Movimento

```bash
# Detectar movimento (motion detection)
ffmpeg -i input.mp4 \
  -vf "split[s0][s1];[s0]psnr=stats_out=stats.p;[s1]psnr=stats_out=stats.p" \
  -f null -

# Usar para extrair frames de movimento
```

### Controlar Progresso

```bash
# Mostrar progresso
./export-focus-frames.sh video.mp4 --progress

# Verificar quantidade de frames
ffmpeg -i video.mp4 -vframes 1 -f null - | \
  grep "Duration:" | awk '{print $1}'
```

---

## ⚠️ Limitações

### Recursos

| Item | Limitação |
|------|-----------|
| Frames | Máximo 1000 por processamento |
| Resolução | Depende do vídeo original |
| Tamanho | PNG pode ser grande |
| Tempo | Depende do intervalo |

### Sistema

| Item | Limitação |
|------|-----------|
| RAM | 1GB mínimo |
| Disk space | 1x tamanho de 1 frame |
| GPU | Não requerido |

### Restrições

| Item | Limitação |
|------|-----------|
| Intervalo | Mínimo 0.5s |
| Duração | Máximo 1 hora |
| FPS | Depende do codec |

---

## 🐛 Troubleshooting

### Erro: "Invalid argument"

**Causa:** FFmpeg versão antiga sem suporte a select

**Solução:**
```bash
# Atualizar FFmpeg
sudo apt install ffmpeg

# Ou usar versão recente
sudo apt install ffmpeg=5:5.1.2-0ubuntu0.22.04.1
```

### Arquivo de saída muito grande

**Causa:** PNG é formato sem compressão (24-bit)

**Solução:**
```bash
# Usar JPEG em vez de PNG
-q:v 8

# Ou reduzir qualidade
-q:v 5
```

### Nenhum frame extraído

**Causa:** Intervalo maior que duração do vídeo

**Solução:**
```bash
# Verifique duração
ffprobe video.mp4 -show_entries format=duration

# Ajuste intervalo
./export-focus-frames.sh video.mp4 --interval 1
```

---

## 💡 Dicas de Productivity

### Workflow Preview

```bash
# 1. Extrair frames
./export-focus-frames.sh video.mp4

# 2. Abrir em viewer
xdg-open frames/

# 3. Selecionar melhores frames
```

### Storyboard Rápido

```bash
# Extrair frames para storyboard
./export-focus-frames.sh video.mp4 --interval 5

# Organizar em grid
ls frames/ | wc -l
```

### Comparar Versões

```bash
# Extrair frames de duas versões
./export-focus-frames.sh video_v1.mp4
./export-focus-frames.sh video_v2.mp4

# Comparar visualmente
```

### Monitorar Duração

```bash
# Calcular número de frames
duration=$(ffprobe video.mp4 -show_entries format=duration -of default=noprint_wrappers=1:nokey=1)
frames=$((duration / 2))
echo "Expected frames: $frames"
```

---

## 📚 Referências

- [FFmpeg Frame Selection](https://ffmpeg.org/ffmpeg-filters.html#select)
- [PNG Format Specification](https://www.w3.org/TR/PNG/)
- [Frame Extraction Guide](https://trac.ffmpeg.org/wiki/ExtractFrames)

---

## 🔄 Versões

### v1.0 (Atual)
- Extração de frames por intervalo
- Qualidade máxima PNG
- Organização automática

### Roadmap
- [ ] Detecção automática de cenas
- [ ] Extração de frames específicos
- [ ] Opção de JPEG
- [ ] Preview inline no Dolphin

---

*Última atualização: 2026-09-29*