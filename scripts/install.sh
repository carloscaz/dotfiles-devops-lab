#!/usr/bin/env bash
set -euo pipefail

DOTFILES_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
BACKUP_SUFFIX="bak.$(date +%Y%m%d%H%M%S)"

declare -A FILES=(
    ["$DOTFILES_DIR/bash/.bashrc"]="$HOME/.bashrc"
    ["$DOTFILES_DIR/bash/.bash_aliases"]="$HOME/.bash_aliases"
    ["$DOTFILES_DIR/git/.gitconfig"]="$HOME/.gitconfig"
    ["$DOTFILES_DIR/vim/.vimrc"]="$HOME/.vimrc"
)

echo "==> Instalando dotfiles desde $DOTFILES_DIR"

for src in "${!FILES[@]}"; do
    dest="${FILES[$src]}"
    if [ -e "$dest" ] && [ ! -L "$dest" ]; then
        echo "    Respaldando $dest -> ${dest}.${BACKUP_SUFFIX}"
        mv "$dest" "${dest}.${BACKUP_SUFFIX}"
    fi
    ln -sfn "$src" "$dest"
    echo "    Enlazado: $dest -> $src"
done

mkdir -p "$HOME/.ssh"
chmod 700 "$HOME/.ssh"
if [ ! -f "$HOME/.ssh/config" ]; then
    cp "$DOTFILES_DIR/ssh/config.example" "$HOME/.ssh/config"
    chmod 600 "$HOME/.ssh/config"
    echo "    Creado ~/.ssh/config desde plantilla"
fi

echo "==> Instalación completada. Ejecuta: source ~/.bashrc"
