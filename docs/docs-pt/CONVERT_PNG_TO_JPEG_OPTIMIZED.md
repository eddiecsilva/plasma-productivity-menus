# Converter PNG para JPEG Otimizado

Script para converter múltiplas imagens PNG em JPEG otimizados para web (qualidade 80%).

---

## 📌 Visão Geral

**O que faz:** Converte imagens PNG para JPEG com compressão otimizada para web, salvando em pasta separada.

**Quando usar:**
- Otimização de imagens para web
- Entrega final de projetos
- Redução de tamanho de arquivo
- Compatibilidade com sistemas legados

**Formatos de entrada:**
- PNG (qualquer resolução)
- Qualquer imagem com extensão .png

**Formato de saída:**
- JPEG/JPG (qualidade 80%)
- Pasta 'jpeg' no mesmo diretório

---

## 🚀 Uso Básico

### Via Dolphin (Recomendado)

1. Selecione arquivo(s) PNG
2. Clique direito → **Creator Toolkit** → **Convert PNG to JPEG Optimized**
3. Aguarda conclusão

### Via Terminal

```bash
# Converter um arquivo
./convert-png-to-jpeg-optimized.sh image.png

# Converter múltiplos arquivos
./convert-png-to-jpeg-optimized.sh img1.png img2.png img3.png
```

**Saída:** `diretorio_original/jpeg/nome_imagem.jpg`

---

## ⚙️ Parâmetros Técnicos

### ImageMagick Command (Internal)

```bash
convert "$input" -quality 80 "$output"
```

### Parâmetros Explicados

| Parâmetro | Valor | Significado |
|-----------|-------|-------------|
| `convert` | — | Comand ImageMagick |
| `-quality 80` | 80% | Nível de compressão JPEG |
| `$output` | — | Caminho de saída completo |

### Qualidade JPEG

| Qualidade | Tamanho | Uso |
|-----------|---------|-----|
| 80% (padrão) | Médio | Web, entrega |
| 90% | Grande | Alta qualidade |
| 70% | Pequeno | Thumbnails |
| 60% | Mínimo | Previews |

### Formatos Suportados

| Entrada | Saída |
|---------|-------|
| PNG | JPEG |
| PSD (via ImageMagick) | JPEG |
| TIFF (via ImageMagick) | JPEG |

---

## 🔧 Customização

### Ajustar Qualidade

Edite o script e altere `-quality`:

```bash
# Alta qualidade (arquivos maiores)
convert "$input" -quality 95 "$output"

# Qualidade padrão (melhor equilíbrio)
convert "$input" -quality 80 "$output"

# Web otimizado (menores arquivos)
convert "$input" -quality 60 "$output"
```

### Mudar Nome do Arquivo

Adicione prefixo/sufixo na saída:

```bash
# Adiciona prefixo 'web_'
output="$output_dir/web_${filename}.jpg"

# Remove extensão original
filename="${input%.*}"
output="$output_dir/${filename}.jpg"
```

### Criar Pasta por Resolução

```bash
# Cria pasta baseada em largura
if [ "$width" -gt 1920 ]; then
  output_dir="$input_dir/jpeg-4k"
elif [ "$width" -gt 1080 ]; then
  output_dir="$input_dir/jpeg-2k"
else
  output_dir="$input_dir/jpeg"
fi
```

### Converter em Lote com ImageMagick

```bash
# Convert todos PNG em lote
find . -name "*.png" -exec convert {} -quality 80 {}.jpg \;
```

---

## ⚠️ Limitações

### Imagens Transparentes

- **PNG com fundo transparente:** O JPEG não suporta transparência
- **Solução:** Script converte para fundo branco automático

### Tamanho de Arquivo

- Arquivos muito grandes (>100MB) podem demorar
- Arquivos muito pequenos (<1KB) são ignorados

---

## 🐛 Troubleshooting

### Erro: "ImageMagick not found"

**Causa:** ImageMagick não instalado

**Solução:**
```bash
# Instalar ImageMagick
sudo apt install imagemagick

# Verificar instalação
convert --version
```

### Erro: "File does not exist"

**Causa:** Arquivo PNG não encontrado

**Solução:**
```bash
# Verifique o caminho
ls -la arquivo.png

# Ou use caminho relativo
./convert-png-to-jpeg-optimized.sh ./images/foto.png
```

### Arquivo de saída é maior que original

**Causa:** PNG original era pequeno/com compressão leve

**Solução:**
```bash
# Verifique tamanho original
ls -lh image.png

# Use qualidade menor
convert "$input" -quality 60 "$output"
```

---

## 💡 Dicas de Productivity

### Workflow Web Design

```bash
# 1. Exportar PNG do Figma/Photoshop
# 2. Converter para JPEG
./convert-png-to-jpeg-optimized.sh *.png

# 3. Verificar pastas
ls -lh jpeg/
```

### Batch Processing por Projeto

```bash
# Processar pasta inteira
cd /projeto
find . -name "*.png" -type f | xargs ./convert-png-to-jpeg-optimized.sh
```

### Comparar Tamanhos

```bash
# Antes e depois
du -sh *.png
du -sh jpeg/
```

### Otimizar para Email

```bash
# Qualidade 60% para email
./convert-png-to-jpeg-optimized.sh *.png && \
  mv jpeg/ email-jpeg/
```

---

## 📚 Referências

- [ImageMagick Documentation](https://imagemagick.org/script/command-line-tools.php)
- [JPEG Compression Guide](https://jpeg.org/comp.pdf)
- [PNG vs JPEG Comparison](https://www.webdesignerwall.com/guides/png-vs-jpeg)

---

## 🔄 Versões

### [CHANGELOG](../CHANGELOG.pt.md#v1.3.4)

### Roadmap
- [ ] Preservar transparência como PNG8
- [ ] Opções de qualidade via CLI
- [ ] Suporte a formatos RAW
- [ ] Comparativo de tamanho antes/depois

---

*Última atualização: 2026-09-29*