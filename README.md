# dotfiles

These are my dotfiles. I use `stow` to manage the symlinks.

# Setup
Run `stow` on the folders if this folder. (ex: `stow bash ghostty`)
## Mac
`brew install git tmux wget stow ripgrep`

## Linux
`sudo apt install curl git tmux wget stow htop ufw ssh ripgrep`

# Setup Commands

## bash

## bat
`bat cache --build`

## clean


## ghostty
### Mac
```bash
brew install --cask ghostty
```

## i3
```bash
sudo pacman -S i3 dmenu i3-gaps polybar rustup rofi xfce4-settings pamixer picom brightnessctl bluez bluez-utils
yay -S i3lock-color
```

## nvim
### Mac
```bash
brew install neovim ripgrep
```

### Linux
```bash
curl -fLO https://github.com/neovim/neovim/releases/latest/download/nvim-linux-x86_64.tar.gz
sudo rm -rf /opt/nvim
sudo mkdir -p /opt/nvim
sudo tar -C /opt/nvim --strip-components=1 -xzf nvim-linux-x86_64.tar.gz
sudo apt-get install ripgrep
```
For ARM64, replace `x86_64` with `arm64` in the archive name. Add `/opt/nvim/bin` to your `PATH` if it is not already present.

### Install tree-sitter-cli
```bash
curl -o- https://raw.githubusercontent.com/nvm-sh/nvm/v0.40.1/install.sh | bash
source ~/.bashrc
nvm install 25
npm install -g tree-sitter-cli
```
## silicon
### Mac
`brew install silicon`

## starship
### Mac
`brew install starship`

### Linux
`curl -sS https://starship.rs/install.sh | sh`

## starship-server
`curl -sS https://starship.rs/install.sh | sh`

## tmux
```bash
git clone https://github.com/tmux-plugins/tpm ~/.local/share/tmux/plugins/tpm
git clone -b v2.1.3 https://github.com/catppuccin/tmux.git ~/.local/share/tmux/plugins/catppuccin/tmux
```

## vim
```bash
curl -fLo ~/.vim/autoload/plug.vim --create-dirs https://raw.githubusercontent.com/junegunn/vim-plug/master/plug.vim
vim +PlugInstall +qall
```

## yazi

## zsh
`git clone https://github.com/zsh-users/zsh-syntax-highlighting.git ~/.zsh/zsh-syntax-highlighting`
`git clone https://github.com/zsh-users/zsh-autosuggestions ~/.zsh/zsh-autosuggestions`
