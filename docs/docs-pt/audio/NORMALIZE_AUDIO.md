# Normalização de Áudio

Script para normalizar o nível de volume em arquivos de áudio, garantindo consistência entre múltiplos arquivos.

---

## 📌 Visão Geral

**O que faz:** Normaliza o volume de arquivos de áudio para um nível padrão (ex: -16 LUFS para streaming).

**Quando usar:**
- Playlist de múltiplos arquivos (volume inconsistente)
- Mastering de áudio para distribuição
- Podcasts e podcasts
- Arquivos para streaming (Spotify, Apple Music, etc.)
- Preservação de faixa dinâmica

**Formatos de entrada:**
- MP3, WAV, FLAC, ALAC, OGG, M4A

**Formato de saída:**
- MP3, WAV, FLAC (mesmo formato que entrada)

---

## 🚀 Uso Básico

### Via Dolphin (Recomendado)

1. Selecione um ou mais arquivos de áudio
2. Clique direito → **Creator Toolkit** → **Normalize Audio**
3. Aguarda conclusão

### Via Terminal

```bash
# Normalizar um arquivo
./normalize-audio.sh audio_origem.mp3

# Normalizar múltiplos arquivos
./normalize-audio.sh track1.mp3 track2.flac track3.wav
```

**Saída:** `audio_origem-normalized.mp3`

---

## ⚙️ Parâmetros Técnicos

### FFmpeg Command (Internal - Loudnorm)

```bash
ffmpeg -hide_banner -i "$input" \
  -af "loudnorm=I=-16:LRA=11:TP=-1.5:linear=true" \
  -c:a copy \
  "${output}"
```

### Parâmetros Explicados

| Parâmetro | Valor | Significado |
|-----------|-------|-------------|
| `-af` | — | Audio filter chain |
| `loudnorm` | — | Normalizador EBU R128 |
| `I=-16` | — | Target Integration Level (-16 LUFS) |
| `LRA=11` | — | True Peak - Integrated Range (11 dB) |
| `TP=-1.5` | — | True Peak limit (-1.5 dBTP) |
| `linear=true` | — | Linear loudness measurement |

### Padrões de Normalização

| Uso | LUFS | LRA | TP |
|-----|------|-----|-----|
| Spotify | -14 | 6-10 | -1.5 |
| Apple Music | -16 | 8 | -1.5 |
| YouTube | -14 | 6-10 | -1.0 |
| Podcast | -16 | 6 | -1.5 |
| Mastering | -24 | 8-12 | -2.0 |
| Broadcasting | -23 | 8 | -2.0 |

---

## 🔧 Customização

### Ajustar Nível de Destino

Edite o script para diferentes padrões:

```bash
# Padrão Spotify (-14 LUFS)
-af "loudnorm=I=-14:LRA=11:TP=-1.5"

# Padrão Apple Music (-16 LUFS)
-af "loudnorm=I=-16:LRA=11:TP=-1.5"

# Mastering (-24 LUFS, faixa dinâmica)
-af "loudnorm=I=-24:LRA=12:TP=-2.5"

# Broadcasting (-23 LUFS)
-af "loudnorm=I=-23:LRA=11:TP=-2.0"
```

### Normalização Agressiva (Peak)

```bash
# Normalizar para pico máximo
-af "volumedetect=vout=0.9,volume=1.0"
```

### Normalização Preservando Faixa Dinâmica

```bash
# Normalizar mantendo dinâmica
-af "loudnorm=I=-16:LRA=14:TP=-2.0"
```

### Múltiplos Filtros

```bash
# Equalização + normalização
-af "eq=t=33500:tp=200:tg=-20,loudnorm=I=-16"

# Normalização + limitador
-af "loudnorm=I=-16,limiter=threshold=-1.5:attack=10ms"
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
| AAC | ✅ |

### Precisão de Medição

| Fator | Impacto |
|-------|---------|
| Codec lossy | Baixa precisão |
| Codec lossless | Alta precisão |
| Mono | Precisa |
| Estéreo | Precisa |

**Nota:** Normalização lossless é recomendada.

### Compatibilidade de Player

| Player | Loudnorm |
|--------|----------|
| VLC | ✅ |
| MPV | ✅ |
| Spotify | ✅ |
| Apple Music | ✅ |
| YouTube | ✅ |

---

## 🐛 Troubleshooting

### Arquivo de saída com ruído

**Causa:** Normalização agressiva

**Solução:**
```bash
# Reduzir agressividade
-af "loudnorm=I=-16:LRA=14:TP=-2.0"
```

### Volume não normalizado corretamente

**Causa:** Erro no filtro loudnorm

**Solução:**
```bash
# Verifique se loudnorm está disponível
ffmpeg -filters | grep loudnorm

# Reinstale FFmpeg
sudo apt install --reinstall ffmpeg
```

### Arquivo muito longo

**Causa:** Normalização processa arquivo inteiro

**Solução:**
```bash
# Use versão mais rápida (apenas metadados)
-af "loudnorm=I=-16:LRA=11:TP=-1.5:print_format=short"
```

### Erro: "Invalid filter value"

**Causa:** Parâmetros inválidos

**Solução:**
```bash
# Use valores válidos
-af "loudnorm=I=-16:LRA=11:TP=-1.5:print_format=json"
```

---

## 📊 Comparativo de Métodos

| Método | Precisão | Velocidade | Uso |
|--------|----------|------------|-----|
| Loudnorm | Alta | Média | Padrão profissional |
| Volumedetect | Média | Rápida | Aproximação |
| Manual (-10dB) | Baixa | Rápida | Estimativa |

**Recomendação:** Use Loudnorm para resultados profissionais.

---

## 💡 Dicas de Produtivity

### Workflow Típico

```bash
# 1. Normalizar arquivo
./normalize-audio.sh track1.mp3

# 2. Extrair metadados
ffprobe track1-normalized.mp3 | grep -i "Volume"

# 3. Comparar com original
./normalize-audio.sh track1.mp3
ffprobe track1-normalized.mp3 | grep -i "Volume"
```

### Batch Processing

```bash
# Normalizar toda playlist
./normalize-audio.sh *.mp3 *.wav *.flac

# Com paralelização
for f in *.mp3; do
  ./normalize-audio.sh "$f"
done
```

### Criar Playlist Normalizada

```bash
# Normalizar e criar playlist
for f in *.mp3; do
  ./normalize-audio.sh "$f"
done > playlist.mp3

# Ou usar tag
m3u8join -o playlist.m3u8 *.mp3
```

---

## 📚 Referências

- [EBU R128 Standard](https://www.ebu.ch/publications/tech-3342)
- [FFmpeg Loudnorm](https://ffmpeg.org/ffmpeg-filters.html#Loudnorm)
- [Loudness Normalization Guide](https://www.12tone.com/2014/10/loudness-normalization-a-complete-guide/)
- [LUFS Explained](https://www.audiosciencereview.com/forum/index.php?threads/lufs-explained.16647/)

---

## 🔄 Versões

### v1.0 (Planejado)
- Normalização EBU R128
- Múltiplos padrões de LUFS
- Preservação de metadados
- Batch processing

### Roadmap
- [ ] Implementar script normalize-audio.sh
- [ ] Suporte a múltiplos padrões via CLI
- [ ] Verificação de faixa dinâmica
- [ ] Exportação de relatórios de loudness
- [ ] Integração com GUI de controle

---

*Última atualização: 2026-09-29*
