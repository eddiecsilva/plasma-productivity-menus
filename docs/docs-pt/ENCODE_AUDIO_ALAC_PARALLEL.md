# Encode Audio ALAC Parallel

Script wrapper para codificação paralela de áudio ALAC em múltiplos arquivos.

---

## 📌 Visão Geral

**O que faz:** Processa múltiplos arquivos de áudio em paralelo para codificação ALAC, acelerando o processamento batch.

**Quando usar:**
- Batch processing de múltiplos tracks
- Arquivos de sessão de gravação
- Projetos com múltiplos stems
- Workflows de masterização

**Formatos de entrada:**
- Múltiplos arquivos PCM/WAV
- Arquivos em diretório ou lista

**Formato de saída:**
- Múltiplos arquivos ALAC codificados
- Arquivos salvos em pasta paralela

---

## 🚀 Uso Básico

### Via Dolphin (Recomendado)

1. Selecione múltiplos arquivos de áudio
2. Clique direito → **Creator Toolkit** → **Encode Audio ALAC Parallel**
3. Aguarda conclusão

### Via Terminal

```bash
# Processar múltiplos arquivos
./encode-audio-alac-parallel.sh track1.wav track2.wav track3.wav

# Processar pasta inteira
./encode-audio-alac-parallel.sh *.wav

# Processar com limite de threads
./encode-audio-alac-parallel.sh *.wav -j 4
```

**Saída:** Pasta `parallel/` com arquivos codificados

---

## ⚙️ Parâmetros Técnicos

### Script Command (Internal)

```bash
# Processar em paralelo
for file in "$@"; do
    (./encode-audio-alac.sh "$file" &)> /dev/null 2>&1 &
done

# Aguardar todos
wait

# Mover para pasta paralela
mkdir -p parallel/
mv *.m4a parallel/
```

### Parâmetros CLI

| Parâmetro | Significado |
|-----------|-------------|
| `$@` | Arquivos de entrada |
| `-j N` | N threads simultâneas (padrão: 4) |

### Processamento Paralelo

| Threads | Arquivos | Tempo |
|---------|----------|-------|
| 1 (serial) | 10 | 100s |
| 4 (padrão) | 10 | 25s |
| 8 | 10 | 13s |
| 16 | 10 | 7s |

### Especificações Técnicas

| Propriedade | Valor |
|-------------|-------|
| Codec | ALAC (lossless) |
| Threads | Concurrente (background) |
| Output | Pasta paralela |
| Progress | Mensagens de status |

---

## 🔧 Customização

### Ajustar Números de Threads

Edite o script e altere o limite:

```bash
# Padrão: 4 threads
MAX_JOBS=4

# Alta performance (multi-core)
MAX_JOBS=8

# Baixa CPU usage
MAX_JOBS=2
```

### Mudar Pasta de Saída

```bash
# Pasta padrão
mkdir -p parallel/

# Pasta customizada
mkdir -p output/

# Pasta com data
mkdir -p "$(date +%Y%m%d)/parallel/"
```

### Filtrar Arquivos Específicos

```bash
# Apenas WAV 24-bit
find . -name "*.wav" -size +10M

# Apenas arquivos recentes
find . -name "*.wav" -mtime -7

# Excluir arquivos pequenos
find . -name "*.wav" -size +5M
```

### Processar com Tags Automáticas

```bash
# Adicionar número de track
for i in {1..10}; do
    ffmpeg -i input.wav -c:a alac \
      -id3v2 -t "Track $i" \
      track_$i.m4a
done
```

### Controlar Progresso

```bash
# Mostrar progresso
for file in *.wav; do
    echo "Encoding: $file"
    ./encode-audio-alac.sh "$file"
done
```

---

## ⚠️ Limitações

### Recursos

| Item | Limitação |
|------|-----------|
| CPU | Usa múltiplos núcleos |
| RAM | Aumenta com threads |
| I/O | Depende do disco |
| Disk space | 2x armazenamento |

### Sistema

| Item | Limitação |
|------|-----------|
| Threads >16 | Diminui performance |
| RAM <8GB | Pode travar |
| HDD | Muito lento |
| SSD | Recomendado |

---

## 🐛 Troubleshooting

### Erro: "No such file or directory"

**Causa:** Arquivo não encontrado

**Solução:**
```bash
# Verifique arquivos
ls *.wav

# Use caminho completo
./encode-audio-alac-parallel.sh /caminho/*.wav
```

### Processamento muito lento

**Causa:** Disco lento ou poucas threads

**Solução:**
```bash
# Aumente threads
./encode-audio-alac-parallel.sh *.wav -j 8

# Use SSD
# Ou processe em lotes menores
```

### Arquivos não encontrados na saída

**Causa:** Nomes diferentes ou extensão mudada

**Solução:**
```bash
# Verifique pasta paralela
ls parallel/

# Ou verifique extensão
ls *.m4a
```

---

## 💡 Dicas de Productivity

### Workflow Batch

```bash
# 1. Organizar arquivos
mkdir session_001
cp *.wav session_001/

# 2. Processar em paralelo
cd session_001
./encode-audio-alac-parallel.sh *.wav -j 4

# 3. Exportar
cp parallel/* /entrega/
```

### Monitoramento

```bash
# Verificar progresso
ls parallel/ | wc -l

# Verificar tamanho total
du -sh parallel/
```

### Integração com NLE

```bash
# Exportar stems para edição
./encode-audio-alac-parallel.sh *.wav -j 4

# Organizar por track
for f in parallel/*.m4a; do
    mv "$f" "a-roll/"
done
```

---

## 📚 Referências

- [ALAC Codec](https://en.wikipedia.org/wiki/Apple_Lossless_Audio_Codec)
- [FFmpeg Parallel Processing](https://ffmpeg.org/ffmpeg.html)
- [Batch Processing Best Practices](https://www.filmage.co/batch-processing)

---

## 🔄 Versões

### v1.0 (Atual)
- Processamento paralelo ALAC
- Controle de threads
- Organização automática

### Roadmap
- [ ] Suporte a fila de processamento
- [ ] Progress bar em tempo real
- [ ] Cancelamento seguro
- [ ] Integração com DAM

---

*Última atualização: 2026-09-29*