#!/bin/bash

set -euo pipefail

OS="$(uname)"

if [ "$OS" = "Darwin" ]; then
    printf "This is Mac\n\n"
    printf "Updating package lists and upgrading existing packages...\n\n"
    brew update
    brew upgrade
    printf "\nInstalling brew packages\n"
    brew bundle install --file "$HOME/config/brew/Brewfile"
    brew bundle cleanup --file "$HOME/config/brew/Brewfile"
elif [ "$OS" = "Linux" ]; then
    printf "This is Linux\n\n"
    printf "Updating package lists and upgrading existing packages...\n"
    printf "\nInstalling apt repositories\n"
    xargs sudo dnf install -y < "$HOME/config/dnf/packages.txt"
    printf "change shell to zsh\n"
    chsh -s $(which zsh)
else
    printf "Unknown system: %s\n" "$OS"
fi

printf "\nLinking Dotfiles\n"

STOW_DIR="$HOME/config"
TARGET_DIR="$HOME"
PACKAGES="aerospace cheatsheet ghostty git k9s nvim sheldon starship sway tmux vim zsh"

for package in $PACKAGES; do
    stow -v -d "$HOME/config" -t "$HOME" "$package"
done

printf "\nDone.\n"
