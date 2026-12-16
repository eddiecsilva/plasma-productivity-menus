# v1.4.0 - 2026-12-16
## Resumo das mudanças
- Removidos os wrappers `*-parallel.sh` e seus `.desktop`. `encode-video-h265.sh`, `encode-audio-alac.sh` e `generate-video-proxy.sh` agora processam vários arquivos em paralelo (2 por vez) quando o GNU Parallel está instalado.
- Restaurado `generate-video-proxy.sh`, do qual o menu de proxy depende.
- Chamadas ao FFmpeg corrigidas: adicionado `-y` (sobrescrita) e erro explícito em caso de falha, em vez de imprimir "Finalizado".
- Corrigidos os nomes de saída de `encode-video-h265.sh` e `encode-audio-alac.sh` (mantém a extensão original).
- Corrigido `export-focus-frames.sh`, que não exportava quadros por causa de um filtro FFmpeg inválido. Removida a palavra "focus" do rótulo do menu e da documentação.
- Corrigido `remove-audio-tracks.sh`: `sem-audio/` é criada ao lado de cada arquivo de entrada.
- Corrigido `convert-png-to-jpeg-optimized`: a ação do menu não correspondia à sua seção, e cada arquivo era convertido duas vezes.
- Identificadores de ação nos `.desktop` não usam mais `_`.
- `extract-audio-mp3.sh` agora é executável no git.
- README e documentação atualizados (`DOCS/` renomeado para `docs/`).
- Histórico do git reescrito para remover `CLAUDE.md`, `AGENTS.md`, `CONTEXT.md`, `opencode.json`, `README-teste.md`, `README.pt-br.md` e `README.pt.md`.

# [CHANGELOG](../CHANGELOG.pt.md#v1.3.3) - 2026-09-27
## Resumo das mudanças
- Adicionado `extract-audio-mp3.desktop` e `extract-audio-mp3.sh` para extração de MP3 com alta fidelidade (320kbps).

# v1.3.2 - 2026-09-08
## Resumo das mudanças
- Corrigido avisos de depreciação do FFmpeg e de formato de pixel no export-focus-frames.sh.
- Padronizados os caminhos Exec em todos os arquivos .desktop e adicionados campos Icon.

# v1.3.0 - 2026-09-08
# v1.3.0 - 2026-09-08
## Resumo das mudanças
- Criado sub-menu unificado "Creator Toolkit".
- Adicionados scripts paralelos para H265, ALAC e Proxy.
- Padronização de ações e sub-menus em todos os arquivos .desktop.
- Correção dos caminhos nos arquivos .desktop para caminhos absolutos.
- Atualização do diretório de instalação padrão para `~/.local/share/kio/servicemenus/`.
- Padronização de nomenclatura de scripts para English kebab-case e limpeza da documentação.

# v1.2.0 - 2026-07-25
## Resumo das mudanças
- Adicionados scripts de processamento de mídia: `convert-multichannel-to-stereo.desktop`, `remove-audio-tracks.desktop`, `generate-video-proxy.desktop`, `extract-audio-pcm.desktop` e `export-focus-frames.desktop`.

# v1.1.0 - 2026-07-22
## Resumo das mudanças
- Renomeado todos os arquivos `.desktop` para usar convenção de nomeação kebab-case para consistência.
- Atualizados todos os arquivos `.desktop` para incluir comentários em inglês antes de comentários em português para clareza.
- Padronizado nomes de scripts para kebab-case para consistência e melhor legibilidade.
- Atualizados todos os arquivos `.desktop` para usar `Name[<idioma>]` para nomes de menu multilíngue, garantindo exibição adequada em ambientes brasileiros.

# v1.0.0 - 2026-07-22
## Resumo das mudanças
- Lançamento inicial com funcionalidades principais para edição de vídeo e gerenciamento de projetos.
- Adicionados `README.md` e `README.pt.md` para documentação bilingue.

### v1.1.0 - 2026-07-25
## Resumo das mudanças
- Adicionado **`create-project-structure.desktop`**: Cria uma estrutura básica de projeto (README, .gitignore) para acelerar a inicialização de novos projetos.
- Atualizado **`README.md`** e **`README.pt.md`** com documentação da nova funcionalidade.

# v0.1.0 - 2026-07-20
## Resumo das mudanças
- Configuração inicial do projeto com arquivos `.desktop` e `.sh` básicos.
- Adicionado `README.md` com descrição inicial do projeto.

# v0.0.1 - 2026-07-19
## Resumo das mudanças
- Commit inicial com estrutura do projeto e scripts básicos.
