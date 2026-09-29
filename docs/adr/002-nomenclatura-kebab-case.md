# [Nomenclatura] Usar kebab-case para nomenclatura de arquivos

**Data:** 2026-09-29
**Status:** accepted

## Contexto

O projeto contém múltiplos scripts de processamento (vídeo, áudio, conversão) que precisam de nomes claros, consistentes e legíveis.

Alternativas consideradas:
- **snake_case** (ex: `convert_multichannel_to_stereo.sh`) - Comum em Python
- **PascalCase** (ex: `ConvertMultichannelToStereo.sh`) - Comum em C#/Java
- **kebab-case** (ex: `convert-multichannel-to-stereo.sh`) - Comum em Linux/Unix/URLs

A escolha afetaria:
- Legibilidade em menus e interfaces gráficas
- Compatibilidade com sistemas de arquivos Linux
- Consistência com documentação e ferramentas de linha de comando

## Decisão

Usar **kebab-case** para todos os nomes de arquivos:

- Scripts: `encode-audio-alac.sh`, `extract-audio-mp3.sh`
- Desktop files: `encode-audio-alac.desktop`, `extract-audio-mp3.desktop`
- Documentação: `ENCODE_AUDIO_ALAC.md` (snake_case em inglês)
- Pastas: `docs-pt/audio/` (kebab-case opcional)

**Regras:**
1. Separação por hífens (`-`), não por underscores
2. Nomes em inglês kebab-case para scripts e desktop files
3. Nomes em inglês snake_case para documentação `.md`
4. Mantém consistência entre `.sh`, `.desktop` e documentação

## Consequências

### Positivas
- Compatibilidade nativa com Linux/Unix (padrão histórico)
- Legibilidade em menus gráficas (hífens renderizam bem)
- Consistência com URLs e ferramentas de linha de comando
- Fácil leitura em interfaces internacionais

### Trade-offs
- Diferente do padrão Python (snake_case)
- Requer cuidado com digitação de hífens vs underscores
- Documentação em snake_case difere dos scripts em kebab-case

### Limitações Futuras
- Scripts com nomes muito longos podem ter problemas em PATH
- Compatibilidade com Windows (mas irrelevante para KDE Plasma)

---

**Decisão relacionada:** ADR-004 (Documentação bilíngue)
