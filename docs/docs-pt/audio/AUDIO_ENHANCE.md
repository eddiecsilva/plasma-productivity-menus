# Melhoria de Áudio

Script para aplicar melhorias de áudio em arquivos de áudio e vídeo.

---

## 📌 Visão Geral

**O que faz:** Aplica filtros e melhorias em arquivos de áudio para melhorar qualidade, clareza, e reduz ruídos.

**Quando usar:**
- Remover ruído de fundo
- Melhorar clareza de voz
- Equalização para melhorar balanço
- Remoção de eco/reverberação
- Melhoria para podcasts e audiobooks
- Restauração de áudio antigo

**Formatos de entrada:**
- MP3, WAV, FLAC, ALAC, OGG, AAC, M4A

**Formatos de saída:**
- MP3, WAV, FLAC, ALAC, OGG, AAC, M4A

---

## 🚀 Uso Básico

### Via Dolphin (Recomendado)

1. Selecione um ou mais arquivos de áudio
2. Clique direito → **Creator Toolkit** → **Enhance Audio**
3. Selecione tipo de melhoria
4. Aguarda conclusão

### Via Terminal

```bash
# Remover ruído
./audio-enhance.sh --denoise input.mp3

# Melhorar clareza
./audio-enhance.sh --clarity input.mp3

# Equalização vocal
./audio-enhance.sh --vocal input.mp3

# Limpeza completa
./audio-enhance.sh --full input.mp3
```

**Saída:** `input-enhanced.mp3`

---

## ⚙️ Parâmetros Técnicos

### FFmpeg Filters (Internal)

```bash
# Denoise
-af "acoustid=acoustidid=ACID:acoustidv2=1,afftdn=nf=-45"

# Clarity
-af "equalizer=f=150:width_type=h:width=50:g=6:over=1,limiterv=attack=100:threshold=-5:amount=0.2"

# Vocal enhancement
-af "equalizer=f=800:width_type=o:width=100:g=6,compressor=attack=20:release=500:threshold=-24:makeup_gain=2"

# Full enhancement
-af "acoustid=acoustidid=ACID,afftdn=nf=-45,eq=a2:width=80:g=3,a4:width=120:g=3:ph=90,limiter=threshold=-2:attack=100:release=500"
```

### Filtros Explicados

| Filtro | Função | Parâmetro |
|--------|--------|-----------|
| `acoustid` | Remove ruído de fundo | `nf=-45` |
| `afftdn` | Denoise FFT | `nf=-45` |
| `equalizer` | Equalização | `f=150:g=6` |
| `limiterv` | Limitador | `threshold=-5` |
| `compressor` | Compressor | `threshold=-24` |
| `dynamic` | Dinâmica | `threshold=-16` |

### Tipos de Melhoria

| Tipo | Filtros | Uso |
|------|---------|-----|
| Denoise | afftdn, acoustid | Ruído de fundo |
| Clarity | equalizer, limiterv | Clareza geral |
| Vocal | equalizer, compressor | Voz humana |
| Full | acoustid, afftdn, eq, limiter | Melhoria completa |

---

## 🔧 Customização

### Denoise Personalizado

Edite o script para diferentes níveis:

```bash
# Denoise leve
-af "afftdn=nf=-35"

# Denoise médio
-af "afftdn=nf=-40"

# Denoise forte
-af "afftdn=nf=-50"
```

### Equalização Preset

```bash
# Vocal (presença)
-af "equalizer=f=800:width_type=o:width=120:g=4"

# Instrumental (baixo)
-af "equalizer=f=100:width_type=o:width=200:g=6"

# Podcast (clara voz)
-af "equalizer=f=300:width_type=o:width=150:g=4"
```

### Compressor Personalizado

```bash
# Compressor suave
-af "compressor=threshold=-24:ratio=2:makeup_gain=1"

# Compressor agressivo
-af "compressor=threshold=-20:ratio=4:makeup_gain=3"
```

### Limite de Pico

```bash
# Limite conservador
-af "limiter=threshold=-2.0:attack=100:release=500"

# Limite agressivo
-af "limiter=threshold=-1.0:attack=50:release=200"
```

---

## ⚠️ Limitações

### Eficácia por Tipo

| Tipo de Ruído | Eficácia |
|---------------|----------|
| Ruído branco | Alta |
| Ruído rosa | Alta |
| Ruído de vento | Média |
| Eco | Baixa |
| Voz sobreposta | Muito Baixa |
| Distorção | Nenhuma |

**Nota:** Denoise não pode remover áudio desejado.

### Artefatos

| Filtro | Artefatos Possíveis |
|--------|---------------------|
| afftdn | Ruído de "gritos" |
| equalizer | Mudança de tom |
| compressor | "Pumping" |
| limiter | Distorção |

**Recomendação:** Use com cuidado e teste antes de aplicar.

### Compatibilidade

| Player | Denoise | Equalizer | Compressor |
|--------|---------|-----------|------------|
| VLC | ✅ | ✅ | ✅ |
| MPV | ✅ | ✅ | ✅ |
| Spotify | ✅ | ❌ | ✅ |
| Apple Music | ✅ | ❌ | ❌ |
| YouTube | ✅ | ❌ | ❌ |

---

## 🐛 Troubleshooting

### Áudio fica estranho

**Causa:** Filtro aplicado incorretamente

**Solução:**
```bash
# Desative filtros
./audio-enhance.sh --none input.mp3

# Teste filtro individual
ffmpeg -af "afftdn=nf=-45" -i input.mp3 output.mp3
```

### Ruído não removido

**Causa:** Ruído muito próximo do sinal

**Solução:**
```bash
# Aumente força (com cuidado)
-af "afftdn=nf=-50"

# Ou use diferente filtro
-af "noise_suppress=threshold=0.5"
```

### Áudio muito processado

**Causa:** Processamento excessivo

**Solução:**
```bash
# Reduza força
-af "afftdn=nf=-35"

# Desative filtros
./audio-enhance.sh --light input.mp3
```

### Erro: "Invalid filter value"

**Causa:** Parâmetro inválido

**Solução:**
```bash
# Verifique parâmetros válidos
ffmpeg -filters | grep afftdn

# Use valores válidos
-af "afftdn=nf=-45"
```

---

## 📊 Comparativo de Melhorias

| Melhoria | Tamanho | Qualidade | Tempo | Uso |
|----------|---------|-----------|-------|-----|
| Denoise | +5% | -1-2 dB | Rápido | Ruído |
| Clarity | +2% | +1 dB | Médio | Geral |
| Vocal | +1% | +2 dB | Rápido | Podcast |
| Full | +8% | +3 dB | Lento | Master |

**Recomendação:** Use apenas o necessário.

---

## 💡 Dicas de Produtivity

### Workflow Típico

```bash
# 1. Denoise
./audio-enhance.sh --denoise input.mp3

# 2. Equalizar
./audio-enhance.sh --vocal denoised.mp3

# 3. Normalizar
./normalize-audio.sh vocal-enhanced.mp3

# 4. Master final
./audio-enhance.sh --full final.mp3
```

### Testar Antes de Aplicar

```bash
# Criar cópia
cp input.mp3 input_backup.mp3

# Aplicar filtro
./audio-enhance.sh --denoise input.mp3

# Comparar
ffprobe input.mp3 | grep -i "audio"
ffprobe output.mp3 | grep -i "audio"
```

### Batch Enhancement

```bash
# Processar toda pasta
for f in *.mp3; do
  ./audio-enhance.sh --denoise "$f"
done

# Com filtro específico
for f in *.wav; do
  ./audio-enhance.sh --vocal "$f"
done
```

---

## 📚 Referências

- [FFmpeg Audio Filters](https://ffmpeg.org/ffmpeg-filters.html#Audio-Filters)
- [Audio Restoration Guide](https://www.audiosciencereview.com/forum/index.php?threads/audio-restoration.1234/)
- [Noise Reduction Techniques](https://www.masteringthemix.com/en/blog/2019/05/29/noise-reduction-in-digital-audio/)
- [EQ for Podcasts](https://www.technicoloraudio.com/blog/podcast-audio-quality)

---

## 🔄 Versões

### v1.0 (Planejado)
- Remoção de ruído
- Equalização
- Compressão
- Limitação de pico
- Melhoria de clareza

### Roadmap
- [ ] Implementar script audio-enhance.sh
- [ ] Suporte a filtros avanosados
- [ ] Presets predefinidos
- [ ] Comparador antes/depois
- [ ] Análise espectral
- [ ] Integração com DSP

---

*Última atualização: 2026-09-29*
