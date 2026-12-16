# Fluxos de trabalho de pós-produção

Exemplo de fluxo com as ações do Creator Toolkit, do material bruto à entrega.

## 1. Proxy para edição

1. Selecione os vídeos brutos (4K ou maiores) no Dolphin.
2. Clique com o botão direito → **Gerar proxy de vídeo leve**.
3. Importe os arquivos da pasta `proxy/` no editor.

Os proxies são H.264 em 1080p para material 4K ou maior, e mantêm a resolução para o restante.

## 2. Renderização final

1. Exporte o projeto do editor.
2. Selecione o arquivo exportado → **Codificar vídeo para H.265 (CUDA)**.
3. O arquivo `<nome>-h265.<extensão>` fica na mesma pasta.

Requer GPU NVIDIA com NVENC.

## 3. Áudio

- Trilhas separadas: **Codificar áudio para ALAC** (sem perdas) ou **Extrair áudio para PCM**.
- Vídeo com várias trilhas para uma só: **Mixar áudio multicanal em estéreo**.
- Versão sem áudio (ex.: para trilha externa): **Remover faixas de áudio**.

## 4. Organização do projeto

- **Criar estrutura de projeto** cria `a-roll`, `b-roll`, `img`, `thumb` e `extras`.

## Paralelismo

Com vários arquivos selecionados e GNU Parallel instalado, as ações de vídeo (H.265, ALAC e proxy) processam 2 arquivos por vez. Cada um usa a GPU, então muitos processos simultâneos podem saturar o NVENC.
