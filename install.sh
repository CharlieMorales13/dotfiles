#!/bin/bash
# Bootstrap de una Mac nueva: Homebrew, apps, shell y ajustes de macOS.
set -euo pipefail

DOTFILES_DIR="$(cd "$(dirname "$0")" && pwd)"

echo "==> Revisando sistema"
if [[ "$(uname)" != "Darwin" ]]; then
  echo "Este script es solo para macOS." && exit 1
fi

echo "==> Homebrew"
if ! command -v brew >/dev/null 2>&1; then
  /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
fi
eval "$(/opt/homebrew/bin/brew shellenv)"
LINE='eval "$(/opt/homebrew/bin/brew shellenv zsh)"'
grep -qxF "$LINE" "$HOME/.zprofile" 2>/dev/null || echo "$LINE" >> "$HOME/.zprofile"

echo "==> Taps de terceros"
brew tap hashicorp/tap
brew trust hashicorp/tap || true

echo "==> Instalando apps del Brewfile"
brew bundle --file="$DOTFILES_DIR/Brewfile"

echo "==> Configurando zsh"
if [[ -f "$HOME/.zshrc" && ! -L "$HOME/.zshrc" ]]; then
  mv "$HOME/.zshrc" "$HOME/.zshrc.backup"
  echo "    Respaldo del .zshrc anterior en ~/.zshrc.backup"
fi
ln -sf "$DOTFILES_DIR/zshrc" "$HOME/.zshrc"

echo "==> Ajustes de macOS"
bash "$DOTFILES_DIR/macos.sh"

echo "==> Touch ID para sudo"
if [[ ! -f /etc/pam.d/sudo_local ]]; then
  sudo sh -c 'sed "s/^#auth/auth/" /etc/pam.d/sudo_local.template > /etc/pam.d/sudo_local'
fi

echo ""
echo "Listo. Pendientes manuales:"
echo "  1. Crear ~/.secrets con tus tokens (chmod 600)"
echo "  2. gh auth login"
echo "  3. Abrir una terminal nueva"
