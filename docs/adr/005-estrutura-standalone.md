# [Estrutura] Criar script standalone para estrutura de projeto

**Data:** 2026-09-29
**Status:** accepted

## Contexto

O projeto Creator Toolkit precisava de uma forma consistente de criar estrutura de pasta para novos projetos de vídeo.

Antes da decisão:
- Estrutura de projeto era definida manualmente pelo usuário
- Inconsistência entre diferentes projetos
- Falta de padronização (README, .gitignore, pastas)

Alternativas consideradas:
- **Documentação apenas** - Usuário lê e cria manualmente
- **Template ZIP** - Baixar e extrair (não ideal para Git)
- **Script standalone** - Executar comando para criar estrutura

## Decisão

Criar `create-project-structure.sh` + `create-project-structure.desktop` para:
- Criar automaticamente estrutura padrão do projeto
- Adicionar arquivos iniciais (README.md, .gitignore)
- Criar pastas organizadas (videos/, output/, frames/)
- Integração via menu KDE Plasma (um clique)

**Arquivos criados:**
```
create-project-structure.sh  →  Script que cria estrutura
create-project-structure.desktop  →  Integração com KDE
```

## Consequências

### Positivas
- Padronização automática de novos projetos
- Acelera início do trabalho (não precisar criar pasta manualmente)
- Consistência entre projetos diferentes
- Fácil acesso via menu do sistema

### Trade-offs
- Script adicional para manter
- Depende de permissões de escrita no diretório alvo
- Não cria conteúdo real, apenas estrutura vazia

### Limitações Futuras
- Estrutura pode não atender necessidades específicas
- Não versiona a estrutura (não entra em Git)
- Customização requer edição do script

---

**Implementação:** Commit `99d1714`
