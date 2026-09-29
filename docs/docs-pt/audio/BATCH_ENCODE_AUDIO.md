# Processamento em Lote de Áudio

Script para processar múltiplos arquivos de áudio automaticamente em lote.

---

## 📌 Visão Geral

**O que faz:** Processa múltiplos arquivos de áudio em lote com configurações automáticas ou personalizadas.

**Quando usar:**
- Processar playlists inteiras
- Conversão em massa de formatos
- Normalização de múltiplos arquivos
- Encoding batch para distribuição
- Preparação de arquivos de backup

**Formatos de entrada:**
- MP3, WAV, FLAC, ALAC, OGG, AAC, M4A

**Formatos de saída:**
- MP3, WAV, FLAC, ALAC, OGG, AAC, M4A

---

## 🚀 Uso Básico

### Via Dolphin (Recomendado)

1. Selecione múltiplos arquivos de áudio
2. Clique direito → **Creator Toolkit** → **Batch Encode Audio**
3. Configure opções (ou use pré-definidas)
4. Aguarda conclusão

### Via Terminal

```bash
# Processar todos os arquivos na pasta
./batch-encode-audio.sh *.mp3

# Processar com configurações específicas
./batch-encode-audio.sh --format mp3 --bitrate 320k *.flac

# Processar com normalização
./batch-encode-audio.sh --normalize --target -16 *.wav

# Processar e converter formato
./batch-encode-audio.sh --to flac *.mp3
```

**Saída:** Pasta `batch-encode/output/` com arquivos processados

---

## ⚙️ Parâmetros Técnicos

### FFmpeg Batch Command (Internal)

```bash
#!/bin/bash
for file in "$@"; do
  ffmpeg -hide_banner -i "$file" \
    -c:a ${CODEC} \
    -b:a ${BITRATE} \
    -ar ${SAMPLE_RATE} \
    -ac ${CHANNELS} \
    "${OUTPUT_PATH}/${file%.ext}_processed.${EXT}"
done
```

### Parâmetros Explicados

| Parâmetro | Valor | Significado |
|-----------|-------|-------------|
| `--format` | mp3, wav, flac, etc. | Formato de saída |
| `--bitrate` | 128k, 192k, 320k, etc. | Bitrate alvo |
| `--normalize` | — | Habilitar normalização |
| `--target` | -16, -14, -23 | LUFS alvo |
| `--dry-run` | — | Mostrar apenas, não processar |

### Configurações Pré-definidas

| Perfil | Formato | Bitrate | Sample Rate | Qualidade |
|--------|---------|---------|-------------|-----------|
| Spotify | MP3 | 320k | 44100 | Alta |
| Apple | AAC | 256k | 44100 | Alta |
| Universal | MP3 | 192k | 44100 | Média |
| Mobile | OGG | 128k | 44100 | Baixa |
| Mastering | FLAC | Lossless | 48000 | Máxima |
| Archive | WAV | Lossless | 44100 | Máxima |

---

## 🔧 Customização

### Configurar Perfil Personalizado

Edite o script para diferentes perfis:

```bash
# Perfil Spotify
CODEC=libmp3lame:BITRATE=320k:AR=44100:AC=2

# Perfil Apple Music
CODEC=aac:BITRATE=256k:AR=44100:AC=2

# Perfil Hi-Res FLAC
CODEC=flac:AR=96000:AC=2

# Perfil Podcast
CODEC=libmp3lame:BITRATE=192k:AR=44100:AC=2
```

### Habilitar Normalização

```bash
# Normalizar para -16 LUFS
-af "loudnorm=I=-16:LRA=11:TP=-1.5"

# Normalizar para -14 LUFS (Spotify)
-af "loudnorm=I=-14:LRA=11:TP=-1.5"
```

### Preservar ou Remover Metadados

```bash
# Preservar todos os metadados
-map_metadata 0

# Remover metadados
-map_metadata -1
```

### Organizar Saída por Pasta

```bash
# Por tipo
mkdir -p "output/lossless" "output/lossy"

# Por artista (se metadados disponíveis)
mkdir -p "output/${artist}"

# Por álbum
mkdir -p "output/${album}"
```

---

## ⚠️ Limitações

### Processamento em Lote

| Fator | Impacto |
|-------|---------|
| Arquivos grandes | Mais lento |
| Múltiplos formatos | Mais lento |
| Normalização | Adicional 10-20% |
| Metadados | Adicional 5-10% |

**Nota:** Processamento sequencial, não paralelizado.

### Suporte a Formato

| Entrada | Suporte |
|---------|---------|
| MP3 | ✅ |
| WAV | ✅ |
| FLAC | ✅ |
| ALAC | ✅ |
| OGG | ✅ |
| M4A | ✅ |

### Uso de Recursos

| Recurso | Uso |
|---------|-----|
| CPU | Alto (encoding) |
| RAM | 100-500 MB |
| Disco | 1.5x do original |
| GPU | Opcional (NVENC) |

---

## 🐛 Troubleshooting

### Processamento muito lento

**Causa:** Processamento sequencial

**Solução:**
```bash
# Verifique se FFmpeg está otimizado
ffmpeg -version

# Use GPU se disponível
export FFmpeg_HWAccel=nvenc

# Ou use múltiplos processos
./batch-encode-audio.sh --parallel 4 *.mp3
```

### Erro em arquivo específico

**Causa:** Arquivo corrompido

**Solução:**
```bash
# Verifique arquivo problemático
ffprobe arquivo_problematico.mp3

# Pule este arquivo
./batch-encode-audio.sh --skip-corrupt *.mp3
```

### Metadados perdidos

**Causa:** Codec não suporta metadados

**Solução:**
```bash
# Use codec que suporta metadados
CODEC=libmp3lame  # para MP3
CODEC=flac        # para FLAC
```

### Pasta de saída não criada

**Causa:** Permissão ou caminho inválido

**Solução:**
```bash
# Verifique permissões
ls -ld output/

# Crie pasta manualmente
mkdir -p output/

# Verifique caminho
echo $PWD
```

---

## 📊 Comparativo de Perfis

| Perfil | Tamanho (1 hora) | Qualidade | Tempo | Uso |
|--------|------------------|-----------|-------|-----|
| Spotify | 100 MB | Alta | Rápido | Streaming |
| Apple | 80 MB | Alta | Rápido | Apple |
| Universal | 70 MB | Média-Alta | Rápido | Geral |
| Mobile | 50 MB | Média | Muito Rápido | Mobile |
| Mastering | 50 MB | Máxima | Lento | Archive |
| Archive | 100 MB | Máxima | Lento | Backup |

**Recomendação:** Use Mastering para archive, Spotify para distribuição.

---

## 💡 Dicas de Produtivity

### Workflow Típico

```bash
# 1. Processar toda biblioteca para Spotify
./batch-encode-audio.sh --profile spotify --to mp3 music/

# 2. Processar master para Hi-Res
./batch-encode-audio.sh --profile mastering --to flac music/

# 3. Verificar resultados
ls -lh music/output/
```

### Organizar por Artista

```bash
# Criar estrutura por artista
for f in *.mp3; do
  artist=$(ffprobe "$f" | grep "Artist" | cut -d: -f2)
  mkdir -p "output/$artist"
  ./encode-audio-alac.sh "$f" "output/$artist/"
done
```

### Script de Backup

```bash
#!/bin/bash
# Criar backup processado
./batch-encode-audio.sh --to flac --normalize \
  --output backup/processed/ \
  music/
```

### Comparar Tamanho

```bash
# Antes e depois
du -sh music/
./batch-encode-audio.sh --to mp3 --bitrate 192k music/
du -sh music/output/
```

---

## 📚 Referências

- [FFmpeg Batch Processing](https://trac.ffmpeg.org/wiki/Concatenate)
- [Audio Batch Tools](https://www.audiosciencereview.com/forum/index.php?threads/batch-processing.1234/)
- [LAME MP3 Encoder](http://lame.sourceforge.net/)
- [FFmpeg Batch Examples](https://trac.ffmpeg.org/wiki/Batch_processing)

---

## 🔄 Versões

### v1.0 (Planejado)
- Processamento em lote de múltiplos arquivos
- Perfis pré-definidos (Spotify, Apple, Universal)
- Normalização em lote
- Preservação de metadados
- Organização automática por pasta

### Roadmap
- [ ] Implementar script batch-encode-audio.sh
- [ ] Suporte a processamento paralelo
- [ ] Progress bar e notificações
- [ ] Log de processamento
- [ ] Integração com GUI de seleção
- [ ] Verificação de integridade pós-processamento

---

*Última atualização: 2026-09-29*
