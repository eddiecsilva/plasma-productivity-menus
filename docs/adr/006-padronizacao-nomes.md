# [Padronização] Renomeação unificada para English kebab-case

**Data:** 2026-09-29
**Status:** accepted

## Contexto

O projeto começou com nomes de arquivos em português e snake_case inconsistente:

```
Conversor-FLAC-para-ALAC.sh
Converter-MultiPista-Simples.sh
recodificar-audio-ALAC.desktop
Audio-para-PCM.desktop
```

Isso causava problemas:
- Inconsistência entre nomes de scripts e desktop files
- Nomes em português não escaláveis (como traduzir para outras línguas?)
- Mistura de hífen e underline
- Dificuldade de busca e organização

Alternativas consideradas:
- **Manter português** - Familiar para usuários BR, mas não internacional
- **Snake_case inglês** - Padrão Python, mas diferente de Linux/Unix
- **Kebab-case inglês** - Padrão Linux, URLs, CLI tools

## Decisão

Refatoração completa para **English kebab-case**:

```
Antes: Conversor-FLAC-para-ALAC.sh
Depois: encode-audio-alac.sh

Antes: recodificar-audio-ALAC.desktop
Depois: encode-audio-alac.desktop

Antes: Converter-MultiPista-Simples.sh
Depois: convert-multichannel-to-stereo.sh

Antes: Audio-para-PCM.desktop
Depois: extract-audio-pcm.desktop
```

**Regras aplicadas:**
1. Todos os nomes em inglês
2. Separação por hífen (-), não underscore
3. Verbos no infinitivo ou particípio (encode, convert, extract)
4. Ordem lógica: ação + objeto (encode-audio-alac)

## Consequências

### Positivas
- Consistência total entre scripts e desktop files
- Padrão Linux/Unix reconhecível
- Nomes descritivos em inglês universal
- Fácil manutenção e busca
- Compatibilidade com ferramentas de linha de comando

### Trade-offs
- **Mudança quebra compatibilidade** - Scripts antigos não encontrados
- **Re-mapeamento necessário** - Todos os .desktop atualizados
- **Documentação precisa ser atualizada** - Links quebrados

### Limitações Futuras
- Scripts com nomes longos podem ter problemas em PATH
- Necessidade de manter mapeamento para nomes antigos (se houver usuários externos)

---

**Implementação:**
- Commit `fb669c2`: Remoção de arquivos antigos
- Commit `7fc8f54`: Padronização completa com cleanup

**Arquivos removidos:**
- Converter-FLAC-para-ALAC.sh
- recodificar-audio-ALAC.desktop
- workflow-report.md (obsoleto)

**Arquivos renomeados:** 12+ arquivos
