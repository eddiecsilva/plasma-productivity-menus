# [Licenca] Usar licença MIT open source

**Data:** 2026-09-29
**Status:** accepted

## Contexto

O projeto Creator Toolkit fornece ferramentas de produtividade para editores de vídeo.
Era necessário definir uma licença para uso, modificação e distribuição do código.

Alternativas consideradas:
- **Proprietário (All rights reserved)** - Máximo controle, mas limita contribuição
- **GPL (Copyleft)** - Código derivado deve ser aberto
- **Apache 2.0** - Permite uso comercial, patents
- **MIT** - Permissiva, mínima restrição
- **BSD 3-clause** - Permissiva com cláusulas específicas

## Decisão

Usar **licença MIT** pela simplicidade e permissividade:

- Permite uso comercial e pessoal
- Permite modificação e distribuição
- Permite uso em projetos proprietários
- Mínima burocracia (apenas crédito ao autor)
- Compatível com quase todas as outras licenças

**Arquivo:** `LICENSE`

**Texto resumido:**
> "Copyright (c) 2024 Edson C da Silva
> 
> Permission is hereby granted, free of charge, to any person obtaining a copy
> of this software and associated documentation files..."

## Consequências

### Positivas
- **Contribuição aberta** - Qualquer um pode usar/modificar
- **Adotabilidade** - Empresas podem usar sem risco legal
- **Mínima complexidade** - Fácil entender e aplicar
- **Compatibilidade** - Não conflita com outras licenças
- **Distribuição livre** - Não há restrições de compartilhamento

### Trade-offs
- **Sem garantia** - "AS IS" sem garantias de funcionamento
- **Sem suporte obrigatório** - Não há obrigação de manter
- **Dificuldade de crédito** - Não impede apropriação sem atribuição

### Limitações Futuras
- **Não requer documentação de licença** em projetos derivados
- **Não requer código aberto** em forks
- **Não impede uso militar/governamental**

---

**Implementação:** Commit `9574849`

---

**Referências:**
- [MIT License Text](https://opensource.org/licenses/MIT)
- [Choose an Open Source License](https://choosealicense.com/)
