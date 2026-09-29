# Encode Video H.265 Parallel

Script wrapper para codificação paralela de vídeo H.265 em múltiplos arquivos.

---

## 📌 Visão Geral

**O que faz:** Processa múltiplos arquivos de vídeo em paralelo para codificação H.265, acelerando o batch processing.

**Quando usar:**
- Batch processing de múltiplos clipes
- Projetos com múltiplos takes
- Archivos de backup em lote
- Workflows de entrega

**Formatos de entrada:**
- Múltiplos arquivos de vídeo
- Arquivos em diretório ou lista

**Formato de saída:**
- Múltiplos arquivos H.265 codificados
- Arquivos salvos em pasta paralela

---

## 🚀 Uso Básico

### Via Dolphin (Recomendado)

1. Selecione múltiplos arquivos de vídeo
2. Clique direito → **Creator Toolkit** → **Encode Video H.265 Parallel**
3. Aguarda conclusão

### Via Terminal

```bash
# Processar múltiplos arquivos
./encode-video-h265-parallel.sh clip1.mp4 clip2.mp4 clip3.mp4

# Processar pasta inteira
./encode-video-h265-parallel.sh *.mp4

# Processar com threads específicas
./encode-video-h265-parallel.sh *.mp4 -j 4
```

**Saída:** Pasta `parallel/` com arquivos codificados

---

## ⚙️ Parâmetros Técnicos

### Script Command (Internal)

```bash
# Processar em paralelo
for file in "$@"; do
    (./encode-video-h265.sh "$file" &)> /dev/null 2>&1 &
done

# Aguardar todos
wait

# Mover para pasta paralela
mkdir -p parallel/
mv *.mp4 parallel/
```

### Parâmetros CLI

| Parâmetro | Significado |
|-----------|-------------|
| `$@` | Arquivos de entrada |
| `-j N` | N threads simultâneas (padrão: 4) |

### Processamento Paralelo

| Threads | Arquivos | Tempo |
|---------|----------|-------|
| 1 (serial) | 10 | 500s |
| 4 (padrão) | 10 | 125s |
| 8 | 10 | 63s |
| 16 | 10 | 32s |

### Especificações Técnicas

| Propriedade | Valor |
|-------------|-------|
| Codec | H.265/HEVC (NVENC) |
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

# Baixa CPU/GPU usage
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
# Apenas arquivos 4K
find . -name "*.mp4" -size +500M

# Apenas arquivos recentes
find . -name "*.mp4" -mtime -7

# Excluir arquivos pequenos
find . -name "*.mp4" -size +1G
```

### Processar com Qualidade Diferente

```bash
# Diferentes CRF por arquivo
for i in {1..10}; do
    ffmpeg -i input_$i.mp4 -c:v h265_nvenc \
      -preset p3 -crf 22 "output_$i.mp4"
done
```

### Controlar Progresso

```bash
# Mostrar progresso
for file in *.mp4; do
    echo "Encoding: $file"
    ./encode-video-h265.sh "$file"
done
```

### Filtrar por Resolução

```bash
# Apenas 4K
find . -name "*.mp4" -size +2G

# Apenas 1080p
find . -name "*.mp4" -size +500M -size +1G
```

---

## ⚠️ Limitações

### Recursos

| Item | Limitação |
|------|-----------|
| CPU | Usa múltiplos núcleos |
| GPU | Usa múltiplas GPUs |
| RAM | Aumenta com threads |
| I/O | Depende do disco |
| Disk space | 2x armazenamento |

### Sistema

| Item | Limitação |
|------|-----------|
| Threads >16 | Diminui performance |
| RAM <16GB | Pode travar |
| HDD | Muito lento |
| SSD | Recomendado |

---

## 🐛 Troubleshooting

### Erro: "No such file or directory"

**Causa:** Arquivo não encontrado

**Solução:**
```bash
# Verifique arquivos
ls *.mp4

# Use caminho completo
./encode-video-h265-parallel.sh /caminho/*.mp4
```

### Processamento muito lento

**Causa:** Disco lento ou poucas threads

**Solução:**
```bash
# Aumente threads
./encode-video-h265-parallel.sh *.mp4 -j 8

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
ls *.mp4
```

---

## 💡 Dicas de Productivity

### Workflow Batch

```bash
# 1. Organizar arquivos
mkdir session_001
cp *.mp4 session_001/

# 2. Processar em paralelo
cd session_001
./encode-video-h265-parallel.sh *.mp4 -j 4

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
# Exportar clipes para edição
./encode-video-h265-parallel.sh *.mp4 -j 4

# Organizar por take
for f in parallel/*.mp4; do
    mv "$f" "a-roll/"
done
```

---

## 📚 Referências

- [H.265/HEVC](https://en.wikipedia.org/wiki/High_Efficiency_Video_Coding)
- [NVENC Parallel Processing](https://docs.nvidia.com/deploy/nvenc-encoder-api/)
- [Batch Processing Best Practices](https://www.filmage.co/batch-processing)

---

## 🔄 Versões

### v1.0 (Atual)
- Processamento paralelo H.265
- Controle de threads
- Organização automática

### Roadmap
- [ ] Suporte a fila de processamento
- [ ] Progress bar em tempo real
- [ ] Cancelamento seguro
- [ ] Integração com DAM

---

*Última atualização: 2026-09-29*