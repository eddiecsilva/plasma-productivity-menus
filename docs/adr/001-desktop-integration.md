# [Desktop Integration] Usar arquivos .desktop para integração com KDE Plasma

**Data:** 2026-09-29
**Status:** accepted

## Contexto

O objetivo do projeto é fornecer ferramentas de produtividade para edição de vídeo e processamento de áudio com integração nativa no ambiente de desktop KDE Plasma.

O usuário precisa acessar rapidamente as ferramentas de processamento (conversão de formatos, extração de áudio, geração de proxies, etc.) diretamente do menu do sistema, sem precisar navegar em terminais ou criar atalhos manualmente.

## Decisão

Criar arquivos `.desktop` para cada script `.sh`. Cada arquivo `.desktop` conterá:

- Link para o script `.sh` correspondente
- Ícone apropriado
- Nome descritivo em português
- Integração com o menu do KDE Plasma (`~/.local/share/kio/servicemenus/`)

**Exemplo de estrutura:**
```
convert-multichannel-to-stereo.desktop  →  convert-multichannel-to-stereo.sh
encode-audio-alac.desktop               →  encode-audio-alac.sh
```

## Consequências

### Positivas
- Menu permanente integrado ao KDE Plasma
- Acesso rápido com um clique
- Ícones visuais para identificação
- Consistência com padrões do Linux/KDE

### Trade-offs
- Duplicação de arquivos (`.desktop` e `.sh`)
- Necessidade de manter sincronia entre ambos
- Instalação manual na pasta correta do usuário

### Limitações Futuras
- Não funciona em ambientes não-KDE sem ajustes
- Requer permissões de escrita em `~/.local/share/kio/servicemenus/`

---

**Referências:**
- [KDE Application Desktop Entry Specification](https://apps.kde.org/desktop-spec/)
- [Linux Desktop Entry Specification](https://specifications.freedesktop.org/desktop-entry-spec/)
