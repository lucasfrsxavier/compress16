# 🎬 compress16

Compressor de vídeo inteligente para linha de comando. Comprime vídeos para um tamanho alvo (padrão: 16 MB) usando **two-pass encoding** com H.264 + AAC.

Perfeito para enviar vídeos em plataformas com limite de upload como Discord, Telegram, e-mail, etc.

## ✨ Funcionalidades

- 🎯 **Tamanho alvo configurável** — Defina o tamanho desejado em MB
- 🔄 **Two-pass encoding** — Compressão precisa que respeita o limite
- 📁 **Detecção automática** — Encontra o vídeo mais recente na pasta
- 📊 **Resumo visual** — Mostra informações do vídeo antes de comprimir
- ✅ **Resultado detalhado** — Exibe taxa de compressão e se ficou dentro do alvo
- 🖥️ **macOS e Linux** — Compatível com ambos os sistemas

## 📋 Requisitos

- [ffmpeg](https://ffmpeg.org/) (inclui `ffprobe`)

```bash
# macOS
brew install ffmpeg

# Ubuntu/Debian
sudo apt install ffmpeg

# Fedora
sudo dnf install ffmpeg
```

## 🚀 Instalação

```bash
git clone https://github.com/lucasfrsxavier/compress16.git
cd compress16
bash install.sh
```

O instalador vai:
1. Verificar se o `ffmpeg` está instalado
2. Copiar o script para um diretório no seu `PATH`
3. Criar a pasta `~/comprimir-video`

## 📖 Como usar

### Modo automático (vídeo mais recente)

Coloque um vídeo na pasta `~/comprimir-video` e rode:

```bash
# Comprimir para 16 MB (padrão)
compress16

# Comprimir para um tamanho específico
compress16 25
```

### Modo direto (arquivo específico)

```bash
# Comprimir um arquivo para 16 MB
compress16 video.mp4

# Comprimir para 10 MB
compress16 video.mp4 10

# Sem confirmação (modo silencioso)
compress16 -s video.mp4 8
```

### Exemplo de saída

```
🎬 compress16 — Compressor de vídeo

  📁 Arquivo:    meu-video.mov (142.3 MB)
  ⏱  Duração:    3m 24s
  🎯 Alvo:       16 MB
  🎞  Bitrate:    580k vídeo | 96k áudio
  📦 Saída:      meu-video-compactado.mp4

  Iniciar compressão? [S/n] s

  ⏳ Pass 1/2 — Analisando vídeo...
  ⏳ Pass 2/2 — Comprimindo...

✅ Concluído!

  📦 Arquivo:     meu-video-compactado.mp4
  📉 Tamanho:     142.3 MB → 15.8 MB (88.9% menor)
  🎯 Alvo:        ✓ Dentro do limite de 16 MB
  📂 Local:       /Users/lucas/comprimir-video/
```

## ⚙️ Opções

| Opção | Descrição |
|-------|-----------|
| `-h`, `--help` | Exibe ajuda |
| `-v`, `--version` | Exibe a versão |
| `-s`, `--sim` | Pula confirmação (modo silencioso) |

## 🎞️ Formatos suportados

`mp4` · `mov` · `mkv` · `avi` · `m4v` · `webm`

## 🔧 Como funciona

1. Detecta o vídeo de entrada (mais recente ou informado)
2. Calcula o **bitrate ideal** baseado na duração e tamanho alvo
3. Reserva 96 kbps para áudio e 4% para overhead do container
4. Executa **two-pass encoding** com libx264 para máxima precisão
5. Gera o arquivo `*-compactado.mp4` na mesma pasta do original

## 📄 Licença

[MIT](LICENSE)
