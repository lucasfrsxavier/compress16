#!/usr/bin/env bash
set -euo pipefail

# ═══════════════════════════════════════════════════════════════════════════════
# install.sh — Instalador do compress16
# ═══════════════════════════════════════════════════════════════════════════════

BOLD='\033[1m'
GREEN='\033[0;32m'
RED='\033[0;31m'
YELLOW='\033[0;33m'
CYAN='\033[0;36m'
DIM='\033[2m'
RESET='\033[0m'

SCRIPT_NAME="compress16"
SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
SCRIPT_PATH="${SCRIPT_DIR}/${SCRIPT_NAME}"

echo -e "\n${BOLD}${CYAN}🎬 Instalador do compress16${RESET}\n"

# ── Verificar se o script existe ──────────────────────────────────────────────
if [[ ! -f "$SCRIPT_PATH" ]]; then
  echo -e "${RED}✖${RESET}  Script '${SCRIPT_NAME}' não encontrado em ${SCRIPT_DIR}"
  exit 1
fi

# ── Verificar ffmpeg ──────────────────────────────────────────────────────────
echo -e "${CYAN}▸${RESET} Verificando dependências..."

if command -v ffmpeg &>/dev/null && command -v ffprobe &>/dev/null; then
  FFMPEG_VERSION=$(ffmpeg -version | head -n 1 | awk '{print $3}')
  echo -e "  ${GREEN}✓${RESET} ffmpeg ${DIM}(${FFMPEG_VERSION})${RESET}"
else
  echo -e "  ${RED}✖${RESET} ffmpeg não encontrado"
  echo ""
  echo "  Instale antes de continuar:"
  echo ""

  if [[ "$(uname)" == "Darwin" ]]; then
    echo "    brew install ffmpeg"
  else
    echo "    sudo apt install ffmpeg    ${DIM}# Debian/Ubuntu${RESET}"
    echo "    sudo dnf install ffmpeg    ${DIM}# Fedora${RESET}"
    echo "    sudo pacman -S ffmpeg      ${DIM}# Arch${RESET}"
  fi
  echo ""
  exit 1
fi

# ── Determinar diretório de instalação ────────────────────────────────────────
INSTALL_DIR=""

if [[ -d "$HOME/.local/bin" ]]; then
  INSTALL_DIR="$HOME/.local/bin"
elif [[ -d "/usr/local/bin" && -w "/usr/local/bin" ]]; then
  INSTALL_DIR="/usr/local/bin"
else
  INSTALL_DIR="$HOME/.local/bin"
  mkdir -p "$INSTALL_DIR"
fi

echo -e "${CYAN}▸${RESET} Instalando em ${BOLD}${INSTALL_DIR}/${SCRIPT_NAME}${RESET}..."

# ── Copiar e dar permissão ────────────────────────────────────────────────────
cp "$SCRIPT_PATH" "${INSTALL_DIR}/${SCRIPT_NAME}"
chmod +x "${INSTALL_DIR}/${SCRIPT_NAME}"

echo -e "  ${GREEN}✓${RESET} Instalado com sucesso"

# ── Verificar se está no PATH ─────────────────────────────────────────────────
if ! echo "$PATH" | tr ':' '\n' | grep -q "^${INSTALL_DIR}$"; then
  echo ""
  echo -e "${YELLOW}⚠${RESET}  ${BOLD}${INSTALL_DIR}${RESET} não está no seu PATH."
  echo ""

  SHELL_NAME="$(basename "$SHELL")"
  case "$SHELL_NAME" in
    zsh)  RC_FILE="~/.zshrc" ;;
    bash) RC_FILE="~/.bashrc" ;;
    *)    RC_FILE="~/.profile" ;;
  esac

  echo "  Adicione ao seu ${RC_FILE}:"
  echo ""
  echo -e "    ${DIM}export PATH=\"${INSTALL_DIR}:\$PATH\"${RESET}"
  echo ""
  echo "  Depois rode:"
  echo -e "    ${DIM}source ${RC_FILE}${RESET}"
  echo ""
else
  echo ""
fi

# ── Criar pasta de vídeos ─────────────────────────────────────────────────────
mkdir -p "$HOME/comprimir-video"
echo -e "${CYAN}▸${RESET} Pasta de vídeos: ${BOLD}~/comprimir-video${RESET}"

# ── Pronto ────────────────────────────────────────────────────────────────────
echo ""
echo -e "${GREEN}✅ Tudo pronto!${RESET} Use com:"
echo ""
echo -e "  ${BOLD}compress16${RESET}                    ${DIM}# vídeo mais recente, 16 MB${RESET}"
echo -e "  ${BOLD}compress16 25${RESET}                 ${DIM}# vídeo mais recente, 25 MB${RESET}"
echo -e "  ${BOLD}compress16 video.mp4${RESET}          ${DIM}# arquivo específico, 16 MB${RESET}"
echo -e "  ${BOLD}compress16 video.mp4 10${RESET}       ${DIM}# arquivo específico, 10 MB${RESET}"
echo -e "  ${BOLD}compress16 --help${RESET}             ${DIM}# ver todas as opções${RESET}"
echo ""
