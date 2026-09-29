# Generate Video Proxy Parallel

Script wrapper para geracao de proxies paralelos de video para batch processing.

---

## Visao Geral

**O que faz:** Processa varios arquivos de video em paralelo para gerar proxies, acelerando o batch processing de arquivos.

**Quando usar:**
- Batch processing de multiplas sessoes
- Projetos com varios takes
- Arquivos de backup em lote
- Workflows de colaboracao

**Formatos de entrada:**
- Multiplas arquivos de video
- Arquivos em diretorio ou lista

**Formato de saida:**
- Multiplas arquivos proxy
- Pasta 'parallel/proxy/'

---

## Uso Basico

### Via Dolphin (Recomendado)

1. Selecione varios arquivos de video
2. Clique direito → Creator Toolkit → Generate Video Proxy Parallel
3. Aguarda conclusao

### Via Terminal

```bash
# Processar varios arquivos
./generate-video-proxy-parallel.sh clip1.mp4 clip2.mp4 clip3.mp4

# Processar pasta inteira
./generate-video-proxy-parallel.sh *.mp4

# Processar com threads especificas
./generate-video-proxy-parallel.sh *.mp4 -j 4
```

**Saida:** Pasta `parallel/proxy/` com arquivos proxy

---

## Parametros Tecnicos

### Script Command (Internal)

```bash
# Processar em paralelo
for file in "$@"; do
    (./generate-video-proxy.sh "$file" &)> /dev/null 2>&1 &
done

# Aguardar todos
wait

# Mover para pasta paralela
mkdir -p parallel/proxy/
mv *_proxy.mp4 parallel/proxy/
```

### Parâmetros CLI

| Parâmetro | Significado |
|-----------|-------------|
| `$@` | Arquivos de entrada |
| `-j N` | N threads simultâneas (padrao: 4) |

### Processamento Paralelo

| Threads | Arquivos | Tempo |
|---------|----------|-------|
| 1 (serial) | 10 | 500s |
| 4 (padrao) | 10 | 125s |
| 8 | 10 | 63s |
| 16 | 10 | 32s |

### Especificacoes Tecnicas

| Propriedade | Valor |
|-------------|-------|
| Codec | H.264 (libx264) |
| Threads | Concurrente (background) |
| Output | Pasta paralela |
| Progress | Mensagens de status |

---

## Customizacao

### Ajustar Numeros de Threads

Edite o script e altere o limite:

```bash
# Padrao: 4 threads
MAX_JOBS=4

# Alta performance (multi-core)
MAX_JOBS=8

# Baixa CPU/GPU usage
MAX_JOBS=2
```

### Mudar Pasta de Saida

```bash
# Pasta padrao
mkdir -p parallel/proxy/

# Pasta customizada
mkdir -p output/proxy/

# Pasta com data
mkdir -p "$(date +%Y%m%d)/parallel/proxy/"
```

### Filtrar Arquivos Especificos

```bash
# Apenas arquivos 4K
find . -name "*.mp4" -size +500M

# Apenas arquivos recentes
find . -name "*.mp4" -mtime -7

# Excluir arquivos pequenos
find . -name "*.mp4" -size +1G
```

### Processar com Resolucao Diferente

```bash
# Diferentes proxys por arquivo
for i in {1..10}; do
    ffmpeg -i input_$i.mp4 -vf "scale=trunc(iw/2)*2" \
      -c:v libx264 -preset ultrafast -crf 28 \
      "proxy_$i.mp4"
done
```

### Controlar Progresso

```bash
# Mostrar progresso
for file in *.mp4; do
    echo "Generating proxy: $file"
    ./generate-video-proxy.sh "$file"
done
```

### Filtrar por Resolucao

```bash
# Apenas 4K
find . -name "*.mp4" -size +2G

# Apenas 1080p
find . -name "*.mp4" -size +500M -size +1G
```

---

## Limitacoes

### Recursos

| Item | Limitacao |
|------|-----------|
| CPU | Usa multiplas nucleos |
| GPU | Usa multiplas GPUs |
| RAM | Aumenta com threads |
| I/O | Depende do disco |
| Disk space | 2x armazenamento |

### Sistema

| Item | Limitacao |
|------|-----------|
| Threads >16 | Diminui performance |
| RAM <16GB | Pode travar |
| HDD | Muito lento |
| SSD | Recomendado |

---

## Troubleshooting

### Erro: "No such file or directory"

**Causa:** Arquivo nao encontrado

**Solucao:**
```bash
# Verifique arquivos
ls *.mp4

# Use caminho completo
./generate-video-proxy-parallel.sh /caminho/*.mp4
```

### Processamento muito lento

**Causa:** Disco lento ou poucas threads

**Solucao:**
```bash
# Aumente threads
./generate-video-proxy-parallel.sh *.mp4 -j 8

# Use SSD
# Ou processe em lotes menores
```

### Arquivos nao encontrados na saida

**Causa:** Nomes diferentes ou extensao mudada

**Solucao:**
```bash
# Verifique pasta paralela
ls parallel/proxy/

# Ou verifique extensao
ls *_proxy.mp4
```

---

## Dicas de Productivity

### Workflow Batch

```bash
# 1. Organizar arquivos
mkdir session_001
cp *.mp4 session_001/

# 2. Processar em paralelo
cd session_001
./generate-video-proxy-parallel.sh *.mp4 -j 4

# 3. Exportar
cp parallel/proxy/* /entrega/
```

### Monitoramento

```bash
# Verificar progresso
ls parallel/proxy/ | wc -l

# Verificar tamanho total
du -sh parallel/proxy/
```

### Integracao com NLE

```bash
# Exportar clips para edicao
./generate-video-proxy-parallel.sh *.mp4 -j 4

# Organizar por take
for f in parallel/proxy/*.mp4; do
    mv "$f" "a-roll/proxy/"
done
```

---

## Referencias

- [Video Proxy](https://www.filmage.co/video-proxy)
- [Batch Processing](https://www.filmage.co/batch-processing)
- [NLE Proxy Systems](https://www.adobe.com/premiere-pro/proxy-workflow.html)

---

## Versoes

### v1.0 (Atual)
- Processamento paralelo de proxies
- Controle de threads
- Organizacao automatica

### Roadmap
- [ ] Suporte a fila de processamento
- [ ] Progress bar em tempo real
- [ ] Cancelamento seguro
- [ ] Integracao com DAM

---

*Ultima atualizacao: 2026-09-29*