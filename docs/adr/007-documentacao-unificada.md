# [Consolidacao] Documentação unificada em pasta docs/

**Data:** 2026-09-29
**Status:** accepted

## Contexto

A documentação estava espalhada de forma inconsistente:
- Arquivos `.md` no raiz do projeto
- Estrutura de pastas não padronizada
- Múltiplers versões de README (README.md, README-teste.md)
- Changelogs duplicados (CHANGELOG.md, changelog.md, CHANGELOG.pt.md)

Isso causava:
- Confusão sobre qual README usar
- Duplicação de conteúdo
- Dificuldade de navegação
- Manutenção fragmentada

Alternativas consideradas:
- **Manter estrutura atual** - Simples, mas inconsistente
- **Documentação separada por idioma** - PT/EN em pastas separadas
- **Pasta docs/ unificada** - Tudo em um lugar, organizado

## Decisão

Consolidar toda documentação em **pasta `docs/`** com estrutura:

```
docs/
├── README.md              # README principal em inglês
├── README.pt-br.md        # README em português
├── CHANGELOG.md           # Changelog em inglês
├── CHANGELOG.pt.md        # Changelog em português
├── WORKFLOWS.md           # Documentação de workflows
├── adr/                   # Architecture Decision Records
│   └── 001-*.md
└── docs-pt/              # Documentação por ferramenta (PT)
    ├── ENCODE_VIDEO_H265.md
    └── audio/
        └── NORMALIZE_AUDIO.md
└── docs-en/              # Documentação por ferramenta (EN)
    ├── ENCODE_VIDEO_H265.md
    └── ...
```

## Consequências

### Positivas
- **Organização centralizada** - Tudo em `docs/`
- **Separação clara por idioma** - docs-pt/ vs docs-en/
- **Facilidade de manutenção** - Saber onde procurar
- **Escalabilidade** - Fácil adicionar novas ferramentas
- **Navegação clara** - README principal no topo

### Trade-offs
- **Migração necessária** - Mover arquivos existentes
- **Links relativos quebrados** - Precisam de atualização
- **Duplicação de conteúdo** - Mesma docs em PT e EN

### Limitações Futuras
- **Expansão vertical** - docs/ pode ficar grande
- **Sistema de busca** - Poderia precisar de indexação
- **Versionamento** - Podia ter docs por versão

---

**Implementação:** Commit `705e331`

**Arquivos movidos:**
- `DOCS/` → `docs/`
- `DOCS/DOCS-en/` → `docs/docs-en/`
- `DOCS/DOCS-pt/` → `docs/docs-pt/`
- `changelog.md` → `CHANGELOG.md` (padronização)

**Limpeza:**
- Remoção de `README-teste.md` (obsoleto)
- Remoção de `changelog.md` duplicado
- Padronização de caminhos em banners
