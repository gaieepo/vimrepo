#!/usr/bin/env bash
# Set up this Vim config on the current machine: link the tracked files into
# $HOME, fetch the plugin manager and colorschemes, then install the plugins.
# Safe to re-run; anything it would replace is moved to <name>.bak.<timestamp>.
set -euo pipefail

SRC="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
STAMP="$(date +%Y%m%d-%H%M%S)"

for tool in git vim; do
  command -v "$tool" >/dev/null 2>&1 || { echo "error: $tool is not installed" >&2; exit 1; }
done

# link <file in this directory> <destination>
link() {
  local src="$SRC/$1" dst="$2"
  if [ -L "$dst" ] && [ "$(readlink "$dst")" = "$src" ]; then
    return
  fi
  if [ -e "$dst" ] || [ -L "$dst" ]; then
    mv "$dst" "$dst.bak.$STAMP"
    echo "backed up  $dst -> $dst.bak.$STAMP"
  fi
  ln -s "$src" "$dst"
  echo "linked     $dst -> $src"
}

# fetch <git url> <destination>: clone once, leave an existing checkout alone
fetch() {
  [ -d "$2" ] && return
  echo "cloning    $1"
  git clone --quiet --depth 1 "$1" "$2"
}

mkdir -p "$HOME/.vim"
link vimrc                   "$HOME/.vimrc"
link plugins.vim             "$HOME/.vim/plugins.vim"
link colors                  "$HOME/.vim/colors"
link google_python_style.vim "$HOME/.vim/google_python_style.vim"

# Vundle manages everything in plugins.vim; the two colorschemes are plain
# Vim packages, and must exist before Vim first reads the vimrc.
fetch https://github.com/VundleVim/Vundle.vim.git "$HOME/.vim/bundle/Vundle.vim"
fetch https://github.com/catppuccin/vim.git       "$HOME/.vim/pack/vendor/start/catppuccin"
fetch https://github.com/morhetz/gruvbox.git      "$HOME/.vim/pack/default/start/gruvbox"

echo "installing plugins (this opens Vim briefly)"
vim +PluginInstall +qall

if ! vim --version | grep -q '+python3'; then
  echo "warning: this Vim was built without +python3, so UltiSnips will not load." >&2
  echo "         On Debian/Ubuntu, install vim-nox or vim-gtk3 instead of vim." >&2
fi

echo "done"
