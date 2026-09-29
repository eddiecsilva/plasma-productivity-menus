# [Performance] Criar versões paralelas para processamento intensivo

**Data:** 2026-09-29
**Status:** accepted

## Contexto

Processamento de vídeo e áudio é intensivo em CPU:
- Renderização de proxies 4K → 720p pode levar horas
- Codificação H.265/ALAC é computacionalmente custosa
- Usuários com hardware moderno (8+ núcleos) sofrem com subutilização

Alternativas consideradas:
- **Processamento sequencial** - Simples, mas lento
- **Processamento paralelizado** - Requer flags `-j N`, mais rápido
- **GPU acceleration (FFmpeg -hwaccel)** - Complexo, requer hardware específico

## Decisão

Criar **pares de scripts** para tarefas de processamento:

| Script Sequencial | Script Paralelo |
|-------------------|-----------------|
| `encode-audio-alac.sh` | `encode-audio-alac-parallel.sh` |
| `encode-video-h265.sh` | `encode-video-h265-parallel.sh` |
| `generate-video-proxy.sh` | `generate-video-proxy-parallel.sh` |

**Scripts paralelos usam:**
- Flag `-j N` do FFmpeg (N = núcleos disponíveis, padrão: 4)
- Mesma lógica de processamento que versão sequencial
- Mesma interface de flags e opções

## Consequências

### Positivas
- Aceleração significativa (4-8x dependendo do hardware)
- Opção para usuários com hardware limitado (sequencial)
- Escalabilidade automática com núcleos disponíveis
- Mesma interface para ambos os scripts

### Trade-offs
- Duplicação de código (scripts separados)
- Manutenção em dois lugares
- Overhead mínimo de gerenciamento de threads

### Limitações Futuras
- Scripts paralelos não funcionam bem em máquinas com 1-2 núcleos
- Processamento paralelo consome mais RAM
- Não aproveita GPU (poderia ser futura melhoria)

---

**Referências:**
- [FFmpeg Threading Documentation](https://ffmpeg.org/ffmpeg.html#Threading-APIs)
- [FFmpeg -j flag](https://ffmpeg.org/ffmpeg.html#Threading-Controllers)
