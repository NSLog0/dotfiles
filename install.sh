#!/bin/bash
# Usage: ./install.sh [--links-only]
set -euo pipefail

DOTFILES="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

# Symlink a repo file into place, keeping any existing file as a backup.
link() {
  local src="$DOTFILES/$1" dest="$2"
  mkdir -p "$(dirname "$dest")"
  [ "$(readlink "$dest" || true)" = "$src" ] && return
  if [ -e "$dest" ] || [ -L "$dest" ]; then
    mv "$dest" "$dest.bak-$(date +%Y%m%d%H%M%S)"
  fi
  ln -s "$src" "$dest"
  echo "linked $dest"
}

link vim/vimrc              "$HOME/.vimrc"
link nvim/init.vim          "$HOME/.config/nvim/init.vim"
link nvim/coc-settings.json "$HOME/.config/nvim/coc-settings.json"
link tmux/tmux.conf         "$HOME/.tmux.conf"
link zsh/zshrc              "$HOME/.zshrc"
if [ "$(uname)" = Darwin ]; then
  link ghostty/config       "$HOME/.config/ghostty/config"
fi

[ "${1:-}" = "--links-only" ] && exit 0

if [ "$(uname)" = Darwin ]; then
  brew bundle --file="$DOTFILES/Brewfile"
fi

# On Linux/WSL install these yourself (apt's Neovim is usually too old)
missing=""
for tool in git zsh curl nvim tmux rg fzf node npm uv; do
  command -v "$tool" >/dev/null || missing="$missing $tool"
done
if [ -n "$missing" ]; then
  echo "Install these first, then run this again:$missing" >&2
  exit 1
fi

if [ ! -d "$HOME/.oh-my-zsh" ]; then
  RUNZSH=no KEEP_ZSHRC=yes sh -c "$(curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh)"
fi

# Python used by Neovim, independent of Homebrew's python
NVIM_PY="$HOME/.local/share/nvim/python"
[ -x "$NVIM_PY/bin/python" ] || uv venv --python 3.13 --managed-python "$NVIM_PY"
uv pip install --python "$NVIM_PY/bin/python" pynvim jedi-language-server autopep8

# TypeScript used by Neovim, so tsserver never runs from a project's node_modules
npm install --ignore-scripts --no-audit --no-fund --prefix "$HOME/.local/share/nvim/typescript" typescript@6.0.3

# vim-plug and plugins
PLUG="$HOME/.vim/autoload/plug.vim"
[ -f "$PLUG" ] || curl -fsSLo "$PLUG" --create-dirs https://raw.githubusercontent.com/junegunn/vim-plug/master/plug.vim
nvim --headless -c 'PlugInstall --sync' -c 'qa!'
