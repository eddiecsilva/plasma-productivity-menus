# [Documentacao] Adicionar dependências e requisitos de hardware

**Data:** 2026-09-29
**Status:** accepted

## Contexto

Os scripts dependem de ferramentas externas que nem todos os usuários têm instaladas.
Era necessário documentar claramente as dependências para evitar falhas de execução.

Dependências identificadas:
- **FFmpeg** - Processamento de vídeo e áudio (principal)
- **ImageMagick** - Conversão de imagens PNG → JPEG
- **Utilitários Linux** - chmod, mkdir, mv (incluídos)

Requisitos de hardware:
- CPU multi-core (para processamento paralelo)
- RAM suficiente (processamento de vídeo consome memória)
- Espaço em disco (arquivos intermediários grandes)

Alternativas consideradas:
- **Instalação automática** - Script que instala dependências
- **Documentação apenas** - Usuário instala manualmente
- **Docker** - Containerizado tudo (isolado, mas complexo)
- **Aplicação GUI** - Abstrai dependências (não era o objetivo)

## Decisão

Adicionar **documentação clara de dependências** nos READMEs:

**No README.md principal:**
```markdown
## Dependências

- [FFmpeg](https://ffmpeg.org/) - Processamento de vídeo e áudio
- [ImageMagick](https://imagemagick.org/) - Conversão de imagens

### Instalação

**Ubuntu/Debian:**
```bash
sudo apt install ffmpeg imagemagick
```

**Fedora:**
```bash
sudo dnf install ffmpeg ImageMagick
```

**Arch Linux:**
```bash
sudo pacman -S ffmpeg imagemagick
```
```

**No READMEs de documentação:**
- Adicionar seção "Requisitos de Hardware"
- Especificar núcleos recomendados
- Mencionar consumo de RAM para tarefas pesadas

## Consequências

### Positivas
- **Redução de falhas** - Usuário sabe o que instalar antes
- **Suporte mais rápido** - Problemas de instalação conhecidos
- **Expectativas claras** - Hardware necessário conhecido
- **Contribuição facilitada** - Novos devs sabem o stack

### Trade-offs
- **Documentação adicional** - Mais conteúdo para manter
- **Atualizações necessárias** - Comandos de instalação mudam
- **Não instala automaticamente** - Ainda requer ação do usuário

### Limitações Futuras
- **Novas dependências** - Se adicionar ferramentas, precisa documentar
- **Distribuições diferentes** - Cada distro tem pacotes diferentes
- **Windows/macOS** - Não é nativo, precisaria de WSL/Docker

---

**Implementação:** Commit `6057ce6`

**Conteúdo adicionado:**
- Seção de dependências nos READMEs
- Comandos de instalação por distribuição
- Notas sobre ambiente de teste
- Requisitos de hardware (núcleos, RAM)
