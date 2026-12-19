#!/bin/bash

set -e

source ~/dotfiles/.install-scripts/linux/.setup.sh

case "$PROCESSOR" in
x86_64)
    NVIM_ARCH="x86_64"
    ;;
aarch64)
    NVIM_ARCH="arm64"
    ;;
*)
    echo "Unsupported architecture: $PROCESSOR"
    exit 1
    ;;
esac

sudo apt install -y ripgrep fzf

curl -fLO "https://github.com/neovim/neovim/releases/latest/download/nvim-linux-${NVIM_ARCH}.tar.gz"
tar -tzf "nvim-linux-${NVIM_ARCH}.tar.gz" >/dev/null
sudo rm -rf /opt/nvim
sudo mkdir -p /opt/nvim
sudo tar -xzf "nvim-linux-${NVIM_ARCH}.tar.gz" -C /opt/nvim --strip-components=1
rm "nvim-linux-${NVIM_ARCH}.tar.gz"

curl -fsSL https://vite.plus | bash

if type vp &>/dev/null; then
    vp env install 26
    vp env default 26
    npm install -g tree-sitter-cli
else
    echo "vp installation failed, skipping node and tree-sitter-cli installation"
fi

cd "$HOME/dotfiles"
stow nvim silicon
