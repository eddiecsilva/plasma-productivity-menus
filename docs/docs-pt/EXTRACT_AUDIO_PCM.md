# Extract Audio PCM

Script para extrair áudio em formato PCM WAV de alta qualidade de múltiplos vídeos.

---

## 📌 Visão Geral

**O que faz:** Extrai trilha de áudio de vídeo e converte para PCM WAV 24-bit de alta qualidade, sem perdas.

**Quando usar:**
- Masterização de áudio
- Archivos de áudio para edição
- Archivos de referência (master)
- Archivos para processamento profissional

**Formatos de entrada:**
- MP4, MOV, MKV, AVI, WVM
- Qualquer vídeo com áudio

**Formato de saída:**
- WAV PCM 24-bit
- Pasta 'audio/' no mesmo diretório

---

## 🚀 Uso Básico

### Via Dolphin (Recomendado)

1. Selecione múltiplos arquivos de vídeo
2. Clique direito → **Creator Toolkit** → **Extract Audio PCM**
3. Aguarda conclusão

### Via Terminal

```bash
# Extrair áudio de um arquivo
./extract-audio-pcm.sh video.mp4

# Extrair de múltiplos arquivos
./extract-audio-pcm.sh video1.mp4 video2.mp4

# Extrair de pasta inteira
./extract-audio-pcm.sh *.mp4
```

**Saída:** `audio/video.wav` (24-bit PCM)

---

## ⚙️ Parâmetros Técnicos

### FFmpeg Command (Internal)

```bash
ffmpeg -i "$input" \
  -vn \
  -acodec pcm_s24le \
  -ar 48000 \
  -ac 2 \
  "$output"
```

### Parâmetros Explicados

| Parâmetro | Valor | Significado |
|-----------|-------|-------------|
| `-vn` | — | Sem vídeo |
| `-acodec pcm_s24le` | — | PCM 24-bit little-endian |
| `-ar 48000` | 48kHz | Sample rate profissional |
| `-ac 2` | 2 | Stereo |

### Especificações PCM

| Propriedade | Valor |
|-------------|-------|
| Formato | WAV (PCM) |
| Bits | 24-bit |
| Sample Rate | 48kHz |
| Channels | Stereo |
| Perdas | Zero (lossless) |

### Comparativo de Qualidade

| Formato | Bits | Perdas | Uso |
|---------|------|--------|-----|
| MP3 | 320kbps CBR | Compressão | Streaming |
| AAC | 256kbps | Compressão | Streaming |
| WAV 16-bit | 16-bit | Sem perdas | Padrão |
| WAV 24-bit | 24-bit | Sem perdas | Profissional |
| FLAC | Lossless | Sem perdas | Archivos |

### Suporte de Dispositivo

| Dispositivo | Suporte | Notas |
|-------------|---------|-------|
| DAW | ✅ Universal | Requer conversão |
| PC | ✅ Universal | Suporte nativo |
| Mobile | ⚠️ Limitado | Converter necessário |
| Web | ⚠️ Limitado | Converter necessário |

---

## 🔧 Customização

### Ajustar Sample Rate

Edite o script e altere `-ar`:

```bash
# Padrão profissional
-ar 48000

# CD quality
-ar 44100

# Alta qualidade
-ar 96000

# DVD quality
-ar 48000
```

### Converter para 32-bit Float

```bash
# 32-bit float para mastering
-acodec pcm_s32le

# 24-bit padrão
-acodec pcm_s24le

# 16-bit para CD
-acodec pcm_s16le
```

### Converter para Mono

```bash
# Mono para economia de espaço
-ac 1

# Stereo (padrão)
-ac 2
```

### Usar Downmix de Surround

```bash
# Downmix automático de 5.1 para stereo
-adtsemv

# Downmix manual
-adtsemv
```

### Adicionar Tags ID3

```bash
# Tags ID3 (WAV não suporta nativamente)
# Usar métodos externos
id3v2 -a "Artista" -t "Título" output.wav
```

### Processar em Lote com FFmpeg

```bash
# Batch extraction com downmix
for video in *.mp4; do
    ffmpeg -i "$video" -vn -acodec pcm_s24le \
      -ar 48000 -ac 2 -adtmse \
      "${video%.mp4}.wav"
done
```

### Filtrar por Faixa de Áudio

```bash
# Extrair apenas faixa 0
-map 0:a:0

# Extrair todas as faixas
-map 0:a
```

### Controle de Volume

```bash
# Normalizar volume (se necessário)
-vol 100

# Aumentar volume
-vol 120

# Reduzir volume
-vol 80
```

---

## ⚠️ Limitações

### Compatibilidade

| Plataforma | Suporte | Notas |
|------------|---------|-------|
| DAW | ✅ Universal | Padrão profissional |
| PC | ✅ Universal | Suporte nativo |
| Mobile | ⚠️ Limitado | Converter para MP3/AAC |
| Web | ⚠️ Limitado | Converter para MP3 |
| Streaming | ❌ Não | Converter para codec comprimido |

### Arquivos

| Item | Limitação |
|------|-----------|
| Tamanho | Grande (2-3x MP3) |
| Compatibilidade | Limitada |
| Transferência | Lenta |
| Storage | Intenso |

### Codec Requirements

- FFmpeg com suporte a PCM WAV
- Espaço em disco suficiente para arquivos grandes

---

## 🐛 Troubleshooting

### Erro: "pcm_s24le not supported"

**Causa:** FFmpeg versão muito antiga

**Solução:**
```bash
# Atualizar FFmpeg
sudo apt install ffmpeg

# Verificar codecs
ffmpeg -decoders | grep pcm
```

### Arquivo muito grande

**Causa:** PCM 24-bit é sem compressão

**Solução:**
```bash
# Usar FLAC (lossless comprimido)
-acodec flac

# Ou WAV 16-bit
-acodec pcm_s16le

# Ou converter para MP3
-acodec libmp3lame -b:a 320k
```

### Arquivo não reproduzível em alguns players

**Causa:** PCM 24-bit requer player específico

**Solução:**
```bash
# Usar player profissional (Audacity, Foobar2000)
# Ou converter para formato compatível
ffmpeg -i audio_24bit.wav -ar 44100 -acodec libmp3lame \
  audio_16bit.mp3
```

---

## 💡 Dicas de Productivity

### Workflow Masterização

```bash
# 1. Extrair PCM master
./extract-audio-pcm.sh video.mp4

# 2. Importar para DAW
# 3. Processar/masterizar
# 4. Exportar para formatos finais
```

### Archive de Alta Qualidade

```bash
# Criar archive master
mkdir audio_master
./extract-audio-pcm.sh *.mp4

# Organizar por projeto
mkdir project_001/audio_master
```

### Comparar com FLAC

```bash
# Extrair PCM
./extract-audio-pcm.sh video.mp4

# Extrair FLAC
ffmpeg -i video.mp4 -vn -acodec flac \
  video.flac

# Comparar tamanhos e qualidade
ls -lh *.wav *.flac
```

### Batch Processing com Downmix

```bash
# Extrair todos com downmix para stereo
for video in *.mp4; do
    ffmpeg -i "$video" -vn -acodec pcm_s24le \
      -ar 48000 -ac 2 -adtmse \
      "${video%.mp4}_downmix.wav"
done
```

---

## 📚 Referências

- [PCM WAV Format](https://en.wikipedia.org/wiki/Pulse-code_modulation)
- [Professional Audio Standards](https://www.ffmpeg.org/documentation.html)
- [FFmpeg PCM Encoding](https://ffmpeg.org/ffmpeg-codecs.html#PCM)

---

## 🔄 Versões

### v1.0 (Atual)
- Extração PCM 24-bit
- Downmix automático para stereo
- Sample rate 48kHz profissional

### Roadmap
- [ ] Suporte a 32-bit float
- [ ] Suporte a 96kHz/192kHz
- [ ] Normalização automática
- [ ] Suporte a multi-channel

---

*Última atualização: 2026-09-29*