# Converter PNG para JPEG otimizado

**Script:** `convert-png-to-jpeg-optimized.sh` · **Menu:** Creator Toolkit → Converter PNG em JPEG otimizado

Converte imagens PNG para JPEG com qualidade 80, usando ImageMagick (`convert`).

## Uso

- **Menu:** selecione um ou mais PNG e escolha a ação.
- **Terminal:** `./convert-png-to-jpeg-optimized.sh imagem.png outra.png`

## Saída

- Pasta `jpeg/` ao lado de cada arquivo de entrada, com o mesmo nome e extensão `.jpg`.
- Se algum arquivo falhar, o script continua com os demais e termina com código de saída 1.
