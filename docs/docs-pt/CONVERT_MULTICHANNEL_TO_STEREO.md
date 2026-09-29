# Convertir Multitrilha para Estéreo

Script para misturar múltiplas trilhas de áudio em um único canal estéreo com normalização.

---

## 📌 Visão Geral

**O que faz:** Mistura automaticamente todas as trilhas de áudio de um vídeo em um único canal estéreo com normalização de volume e loudness.

**Quando usar:**
- Vídeos com múltiplos canais de áudio (5.1, 7.1, stereo duplicado)
- Arquivos importados de câmeras profissionais
- Mixagem rápida para edição
- Arquivos com áudio desbalanceado

**Formatos de entrada:**
- MP4, MOV, MKV, AVI com múltiplas trilhas de áudio
- Qualquer formato com 2+ streams de áudio

**Formato de saída:**
- MP4 (Áudio AAC estéreo 192kbps, normalizado)

---

## 🚀 Uso Básico

### Via Dolphin (Recomendado)

1. Selecione arquivo com múltiplas trilhas de áudio
2. Clique direito → **Creator Toolkit** → **Mix Audio Multichannel to Stereo**
3. Aguarda conclusão

### Via Terminal

```bash
# Misturar arquivo único
./convert-multichannel-to-stereo.sh video_5.1.mp4

# Misturar múltiplos arquivos
./convert-multichannel-to-stereo.sh video1.mov video2.mkv
```

**Saída:** `video_origem_mixed.mp4` (no mesmo diretório)

---

## ⚙️ Parâmetros Técnicos

### FFmpeg Command (Internal)

```bash
ffmpeg -i "$input" \
  -filter_complex "amix=inputs=$n_audio:normalize=1,loudnorm=I=-16:TP=-1.5:LRA=11[aout]" \
  -map 0:v -map "[aout]" \
  -c:v copy -c:a aac -b:a 192k \
  "$output"
```

### Parâmetros Explicados

| Parâmetro | Valor | Significado |
|-----------|-------|-------------|
| `amix` | — | Mistura todas as entradas |
| `inputs=$n_audio` | — | Define número de inputs |
| `normalize=1` | — | Normaliza volume máximo |
| `loudnorm=I=-16` | — | Target Integrated LUFS (-16) |
| `TP=-1.5` | — | True Peak (-1.5 dBTP) |
| `LRA=11` | — | Loudness Range (11 LU) |
| `-c:v copy` | — | Cópia de vídeo sem re-encode |
| `-c:a aac` | — | Codec AAC para áudio |
| `-b:a 192k` | — | Bitrate 192kbps |

### Valores de Loudnorm

| Configuração | Integrated | True Peak | Uso |
|--------------|------------|-----------|-----|
| Broadcast | -16 LUFS | -1.5 dBTP | TV, streaming |
| Music | -23 LUFS | -1.0 dBTP | YouTube, Spotify |
| Film | -27 LUFS | -1.0 dBTP | Cinema, Netflix |
| Podcast | -16 LUFS | -1.5 dBTP | Streaming, web |

---

## 🔧 Customização

### Ajustar Target LUFS

Edite o script e altere `loudnorm`:

```bash
# Para TV (EBU R128)
loudnorm=I=-23:TP=-1.5:LRA=7

# Para Cinema (Rec. ITU-R BS.1770)
loudnorm=I=-27:TP=-2.0:LRA=14

# Para Spotify
loudnorm=I=-14:TP=-1.0:LRA=8
```

### Preservar Canais Originais

Se quiser apenas mixar mas manter canais:

```bash
# Sem normalização
-amix=inputs=$n_audio:normalize=0
```

### Mudar Codec de Saída

```bash
# AAC 320kbps (máxima qualidade)
-c:a aac -b:a 320k

# Opus (web/streaming)
-c:a libopus -b:a 128k

# AAC lossless (se suportado)
-c:a aac -b:a 384k
```

---

## ⚠️ Limitações

### Arquivos com Poucas Trilhas

| Trilhas | Ações |
|---------|-------|
| 1 | Mostra mensagem, não processa |
| 2 | Processa normalmente |
| 3+ | Processa com normalização |

### Limitações de Normalização

- Não funciona em arquivos sem metadados de loudness
- Pode alterar leve o conteúdo dinâmico
- Preserva apenas LUFS e True Peak

---

## 🐛 Troubleshooting

### Erro: "O arquivo selecionado possui apenas 1 trilha(s) de áudio"

**Causa:** Arquivo não tem múltiplas trilhas

**Solução:** Não há, o script detecta automaticamente. Use outro script para conversão.

### Erro: "Invalid argument 'I=-16'"

**Causa:** FFmpeg versão antiga sem suporte a loudnorm

**Solução:**
```bash
# Atualize FFmpeg
sudo apt install ffmpeg

# Ou versão recente
sudo apt install ffmpeg=5:5.1.2-0ubuntu0.22.04.1
```

### Arquivo de saída tem áudio muito alto/baixo

**Causa:** Metadados de loudness não encontrados no original

**Solução:**
```bash
# Desative normalização
-amix=inputs=$n_audio:normalize=0
```

---

## 💡 Dicas de Productivity

### Workflow Típico

```bash
# 1. Importar vídeo com múltiplas trilhas
# 2. Mixar para estéreo
./convert-multichannel-to-stereo.sh video_5.1.mp4

# 3. Editar no NLE
# 4. Renderizar final
```

### Batch Processing

```bash
# Processar múltiplos arquivos
./convert-multichannel-to-stereo.sh *.mp4

# Processar com filtro
./convert-multichannel-to-stereo.sh $(ls *_5.1.* *_7.1.*)
```

### Verificar Trilhas Antes

```bash
# Contar trilhas de áudio
ffprobe -v error -select_streams a \
  -show_entries stream=index -of csv=p=0 video.mp4 | wc -l
```

### Monitoramento de Loudness

```bash
# Verificar loudness original
ffprobe -v error -show_entries stream=channel_layout \
  -select_streams a:0 -of default compact video.mp4
```

---

## 📚 Referências

- [EBU R128 Standard](https://www.ebu.ch/publications/detail/tech-3344)
- [ITU-R BS.1770](https://www.itu.int/dms_pubrec/itu-r/rec/b/R-REC-BS.1770-4-201510-S!!PDF-E.pdf)
- [FFmpeg Loudnorm Filter](https://ffmpeg.org/documentation/9.2/ffmpeg-filters.html#loudnorm)

---

## 🔄 Versões

### [CHANGELOG](../CHANGELOG.pt.md#v1.3.4)

### Roadmap
- [ ] Suporte a canais de saída 5.1/7.1
- [ ] Preservar metadados de loudness
- [ ] Interface gráfica para ajustes
- [ ] Verificação automática de faixa dinâmica

---

*Última atualização: 2026-09-29*