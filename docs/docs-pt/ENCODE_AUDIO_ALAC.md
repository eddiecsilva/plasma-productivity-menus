# Encode Audio ALAC

Script para codificar áudio em formato Apple Lossless (ALAC) com alta qualidade.

---

## 📌 Visão Geral

**O que faz:** Codifica áudio em formato ALAC (Apple Lossless Audio Codec) mantendo qualidade lossless com menor tamanho de arquivo.

**Quando usar:**
- Arquivos Apple/Mac
- Archivos para iPhone/iPad
- Masterização lossless
- Archivos para Apple Music

**Formatos de entrada:**
- PCM/WAV (não comprimido)
- Arquivos com múltiplas trilhas

**Formato de saída:**
- MP4 com codec ALAC
- Arquivos lossless 100%

---

## 🚀 Uso Básico

### Via Dolphin (Recomendado)

1. Selecione arquivo de áudio PCM/WAV
2. Clique direito → **Creator Toolkit** → **Encode Audio ALAC**
3. Aguarda conclusão

### Via Terminal

```bash
# Codificar arquivo único
./encode-audio-alac.sh audio.wav

# Codificar com nome customizado
./encode-audio-alac.sh audio.wav -o output.m4a

# Processar múltiplos arquivos
./encode-audio-alac.sh *.wav
```

**Saída:** `audio_original.m4a` (no mesmo diretório)

---

## ⚙️ Parâmetros Técnicos

### FFmpeg Command (Internal)

```bash
ffmpeg -i "$input" \
  -c:a alac \
  "$output"
```

### Parâmetros Explicados

| Parâmetro | Valor | Significado |
|-----------|-------|-------------|
| `-c:a alac` | — | Codec Apple Lossless |
| `$output` | — | Caminho de saída |

### Especificações ALAC

| Propriedade | Valor |
|-------------|-------|
| Codec | ALAC (Apple Lossless) |
| Compatibilidade | Apple devices, macOS, iOS |
| Qualidade | Lossless 100% |
| Tamanho | ~50% de WAV |
| Tarifa | Compatível com AAC |

### Suporte de Dispositivo

| Dispositivo | Suporte |
|-------------|---------|
| iPhone/iPad | ✅ Nativo |
| macOS | ✅ Nativo |
| Android | ⚠️ Via app |
| PC Windows | ⚠️ Via codec |
| Web | ⚠️ Via converter |

---

## 🔧 Customização

### Ajustar Bitrate de Saída

Edite o script e altere os parâmetros:

```bash
# ALAC padrão (qualidade máxima)
-c:a alac

# Com tags ID3
-id3v2 -v2.3 -a "Artista" -t "Título"
```

### Codificar com Tags ID3

Adicione metadados ao arquivo:

```bash
# Tags ID3 v2.3
-id3v2 -v2.3 \
  -a "Artista" \
  -t "Título" \
  -A "Álbum" \
  -d "Ano"

# Tags ID3 v2.4
-id3v2 -v2.4 \
  --title "Título" \
  --artist "Artista" \
  --album "Álbum"
```

### Converter para M4A

Edite a extensão de saída:

```bash
# Padrão: .m4a
output="$input.m4a"

# Alternativa: .mp4
output="$input.mp4"
```

### Processar em Lote com FFmpeg

```bash
# Batch encoding com tags
for file in *.wav; do
    ffmpeg -i "$file" -c:a alac -id3v2 -t "$(basename $file .wav)" \
      -a "$(basename $file .wav)" "${file%.wav}.m4a"
done
```

---

## ⚠️ Limitações

### Compatibilidade

| Plataforma | Suporte |
|------------|---------|
| iOS/iPadOS | ✅ Nativo |
| macOS | ✅ Nativo |
| Windows | ⚠️ Codec necessário |
| Linux | ⚠️ Codec necessário |
| Web browsers | ⚠️ Via converter |

### Arquivos

| Tipo | Limitação |
|------|-----------|
| Mono | Suportado |
| Stereo | Suportado |
| 5.1 Surround | Suportado |
| 7.1 Surround | Suportado |
| >7.1 | Não testado |

### Codec Requirements

- FFmpeg com suporte a ALAC
- Biblioteca libfdk-aac (opcional)

---

## 🐛 Troubleshooting

### Erro: "Unknown encoder 'alac'"

**Causa:** FFmpeg não tem codec ALAC instalado

**Solução:**
```bash
# Instalar libfdk-aac ou codec-alac
sudo apt install ffmpeg libfdk-aac-dev

# Ou adicionar codec manualmente
ffmpeg -hide_banner -c:a alac -f lavfi -i testsrc -t 5 test.m4a
```

### Erro: "Invalid argument"

**Causa:** Argumento inválido ou arquivo corrompido

**Solução:**
```bash
# Verifique o arquivo
ffprobe "$input"

# Verifique argumentos
ffmpeg -h encoder=alac
```

### Arquivo muito grande

**Causa:** Arquivo ALAC é lossless, mantém qualidade original

**Solução:**
```bash
# Use AAC compressido em vez de ALAC
-c:a aac -b:a 256k

# Ou AAC lossy de alta qualidade
-c:a aac -b:a 320k
```

---

## 💡 Dicas de Productivity

### Workflow Apple

```bash
# 1. Importar áudio PCM
# 2. Codificar ALAC
./encode-audio-alac.sh track.wav

# 3. Importar para Final Cut/Lightroom
# 4. Exportar final
```

### Archive Lossless

```bash
# Criar arquivo de master
./encode-audio-alac.sh master.wav

# Criar cópia de backup
cp master.m4a master_backup.m4a
```

### Comparar Tamanhos

```bash
# WAV vs ALAC
ls -lh audio.wav
ls -lh audio.m4a

# Ratio esperado: ~0.5 (50%)
```

### Batch Processing com Qualidade

```bash
# Processar com progresso
for f in *.wav; do
    echo "Processing: $f"
    ./encode-audio-alac.sh "$f"
done
```

---

## 📚 Referências

- [ALAC Specification](https://www.mpg123.de/static/alac.pdf)
- [Apple Lossless Audio Codec](https://en.wikipedia.org/wiki/Apple_Lossless_Audio_Codec)
- [FFmpeg ALAC Documentation](https://ffmpeg.org/ffmpeg-codecs.html#Alac)

---

## 🔄 Versões

### v1.0 (Atual)
- Codificação ALAC lossless
- Compatibilidade Apple
- Feedback de progresso

### Roadmap
- [ ] Suporte a tags ID3 avançadas
- [ ] Conversão bidirecional (ALAC↔WAV)
- [ ] Batch processing com tags
- [ ] Suporte a codecs alternativos

---

*Última atualização: 2026-09-29*