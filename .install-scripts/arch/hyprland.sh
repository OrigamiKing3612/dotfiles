#!/bin/bash

set -e

source ~/dotfiles/.install-scripts/arch/.setup.sh

sudo pacman -S hyprland hypridle hyprlock hyprpaper waybar hyprpolkitagent swaync blueman alsa-utils bluez brightnessctl pavucontrol pamixer hyprlauncher hyprtoolkit hyprutils
yay -S hyprshot wlogout inotify-tools nmrs

stow hypr

sudo mkdir -p /usr/share/wlogout/icons
sudo ln -s ~/.config/wlogout/icons/* /usr/share/wlogout/icons/
chmod +r ~/.config/wlogout/icons/*.svg
