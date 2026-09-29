# [Documentação] Manter documentação bilíngue (português/inglês)

**Data:** 2026-09-29
**Status:** accepted

## Contexto

O projeto oferece ferramentas de produtividade para editores de vídeo que podem:
- Operar em Brasil (português brasileiro predominante)
- Operar em Portugal (português europeu)
- Ter interesse internacional (inglês)

Alternativas consideradas:
- **Apenas português** - Mais fácil manutenção, mas limita alcance
- **Apenas inglês** - Padrão da indústria, mas exclui usuários lusófonos
- **Bilingue (PT/EN)** - Maior alcance, mas duplicação de conteúdo
- **I18n via gettext** - Complexo, requer infraestrutura de tradução

## Decisão

Manter **documentação separada em português e inglês**:

```
docs/
├── docs-pt/          # Documentação em português
│   ├── ENCODE_VIDEO_H265.md
│   ├── README.pt.md
│   └── audio/        # Subdiretório temático
│       ├── NORMALIZE_AUDIO.md
│       └── ...
└── docs-en/          # Documentação em inglês
    ├── ENCODE_VIDEO_H265.md
    ├── README.md
    └── ...
```

**Estrutura:**
- Cada ferramenta tem versão PT e EN
- Nomes de arquivos em inglês (padrão da indústria)
- Conteúdo traduzido para português
- Subdiretório `audio/` em PT para agrupar documentação de áudio

## Consequências

### Positivas
- Acessibilidade para usuários internacionais
- Melhor experiência para usuários lusófonos
- Alinhamento com conteúdo técnico em inglês
- Facilita contribuição comunitária

### Trade-offs
- Duplicação de conteúdo (manutenção em dois lugares)
- Risco de inconsistência entre versões
- Maior tempo de atualização (traduzir + revisar)

### Limitações Futuros
- Não escala para mais idiomas sem refatoração
- Dificuldade de manter sincronia (requer disciplina)
- Não há sistema de tradução automática (tradução manual)

---

**Decisão relacionada:** ADR-002 (Nomenclatura - nomes de arquivos em inglês)
