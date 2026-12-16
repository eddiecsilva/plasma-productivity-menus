# Criar estrutura de projeto

**Script:** `create-project-structure.sh` · **Menu:** Creator Toolkit → Criar estrutura de projeto

Cria as pastas padrão de um projeto de vídeo dentro do diretório escolhido.

## Pastas criadas

| Pasta | Uso |
| --- | --- |
| `a-roll/` | Gravações principais (fala, cena) |
| `b-roll/` | Imagens de apoio |
| `img/` | Imagens e artes |
| `thumb/` | Miniaturas |
| `extras/` | Materiais diversos |

## Uso

- **Menu:** clique com o botão direito em uma pasta.
- **Terminal:** `./create-project-structure.sh ~/projetos/novo-video` (cria a pasta se ela não existir). Sem argumento, o script encerra com erro.
