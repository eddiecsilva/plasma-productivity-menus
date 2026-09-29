# Criar Estrutura de Projeto

Script para criar automaticamente a pasta de projeto padrão do Creator Toolkit.

---

## 📌 Visão Geral

**O que faz:** Cria automaticamente todas as pastas necessárias para um novo projeto de edição de vídeo.

**Quando usar:**
- Início de novo projeto
- Organização de arquivos B-roll
- Preparação de entrega
- Workflows de equipe

**Formatos de entrada:**
- Nenhum (requer apenas diretório alvo)

**Formato de saída:**
- Estrutura de pastas padronizada

---

## 🚀 Uso Básico

### Via Dolphin (Recomendado)

1. Clique direito na pasta do projeto
2. Creator Toolkit → Create Project Structure
3. Aguarda conclusão

### Via Terminal

```bash
# Criar estrutura na pasta atual
./create-project-structure.sh .

# Criar estrutura em pasta específica
./create-project-structure.sh /projetos/entrega/projeto-001

# Criar estrutura relativa
./create-project-structure.sh ../entregas/meu-projeto
```

**Saída:** 5 pastas criadas dentro do diretório especificado

---

## ⚙️ Parâmetros Técnicos

### Script Command (Internal)

```bash
TARGET_DIR="$1"

for dir in "a-roll" "b-roll" "img" "thumb" "extras"; do
    mkdir -p "$TARGET_DIR/$dir"
    echo "📁 Criada: $TARGET_DIR/$dir"
done
```

### Diretórios Criados

| Diretório | Uso |
|-----------|-----|
| `a-roll` | Takes principais (A-roll) |
| `b-roll` | Takes de apoio/segundos planos |
| `img` | Imagens estáticas, gráficos, thumbnails |
| `thumb` | Thumbnails do projeto, frames |
| `extras` | Arquivos extras, backups, referências |

### Estrutura Resultante

```
projeto/
├── a-roll/
├── b-roll/
├── img/
├── thumb/
└── extras/
```

---

## 🔧 Customização

### Adicionar Mais Pastas

Edite o script e adicione ao loop:

```bash
# Adicione novas pastas
for dir in "a-roll" "b-roll" "img" "thumb" "extras" "music" "audio" "final"; do
    mkdir -p "$TARGET_DIR/$dir"
done
```

### Criar Subpastas

```bash
# Cria subestrutura
for dir in "a-roll" "b-roll" "img" "thumb" "extras"; do
    mkdir -p "$TARGET_DIR/$dir"
    mkdir -p "$TARGET_DIR/$dir/raw"
    mkdir -p "$TARGET_DIR/$dir/processed"
done
```

### Personalizar Nomes

```bash
# Nomes customizados
for dir in "footage" "media" "images" "thumbnails" "assets"; do
    mkdir -p "$TARGET_DIR/$dir"
done
```

---

## ⚠️ Limitações

### Pastas Padrão

| Item | Limitação |
|------|-----------|
| Nomes | Apenas pastas simples (sem espaços) |
| Subpastas | Não cria subpastas recursivas |
| Permissões | Usa permissões padrão do sistema |

### Dependências

- Nenhuma dependência externa
- Funciona em qualquer sistema com bash

---

## 🐛 Troubleshooting

### Erro: "Nenhum diretório fornecido"

**Causa:** Nenhum argumento passado ao script

**Solução:**
```bash
# Sempre forneça o diretório alvo
./create-project-structure.sh /caminho/para/pasta
```

### Erro de permissão ao criar pasta

**Causa:** Falta permissão de escrita no diretório alvo

**Solução:**
```bash
# Verifique permissões
ls -ld /caminho/para/pasta

# Ou altere permissões
sudo chmod +w /caminho/para/pasta
```

### Pasta já existe

**Causa:** Diretoria já foi criada anteriormente

**Solução:**
```bash
# Script ignora pastas existentes (mkdir -p)
# Verifique manualmente o que já existe
ls -la pasta-alvo/
```

---

## 💡 Dicas de Productivity

### Workflow Típico

```bash
# 1. Criar estrutura
mkdir meu-projeto
./create-project-structure.sh meu-projeto

# 2. Organizar arquivos
cp video_main.mp4 meu-projeto/a-roll/
cp clips_bonus.mp4 meu-projeto/b-roll/
cp graphics.png meu-projeto/img/
```

### Template Automático

```bash
# Criar template com prefixo
for project in "projeto-001" "projeto-002" "projeto-003"; do
    mkdir -p "/projetos/$project"
    ./create-project-structure.sh "/projetos/$project"
done
```

### Integração com NLE

```bash
# Exportar estrutura para NLE
./create-project-structure.sh "$PROJECT_PATH"

# Organizar arquivos exportados
cp /tmp/export/* "$PROJECT_PATH/a-roll/"
```

---

## 📚 Referências

- [Creator Toolkit Documentation](https://github.com/your-repo)
- [Video Project Structure Best Practices](https://www.filmage.co/project-structure)

---

## 🔄 Versões

### [CHANGELOG](../CHANGELOG.pt.md#v1.3.4)

### Roadmap
- [ ] Configurar estrutura personalizada
- [ ] Criar subpastas automáticas
- [ ] Suporte a templates
- [ ] Integração com sistemas de versionamento

---

*Última atualização: 2026-09-29*