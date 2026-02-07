#!/bin/bash

# Colors
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

echo -e "${GREEN}╔═══════════════════════════════════════╗${NC}"
echo -e "${GREEN}║     Dotfiles Installation Script     ║${NC}"
echo -e "${GREEN}╚═══════════════════════════════════════╝${NC}"
echo ""

# Check if stow is installed
if ! command -v stow &> /dev/null; then
    echo -e "${YELLOW}GNU Stow not found. Installing...${NC}"
    sudo apt install -y stow
fi

# Backup existing configs
echo -e "${YELLOW}Creating backup of existing configs...${NC}"
BACKUP_DIR=~/dotfiles-backup-$(date +%Y%m%d-%H%M%S)
mkdir -p "$BACKUP_DIR"

[[ -f ~/.zshrc ]] && cp ~/.zshrc "$BACKUP_DIR/"
[[ -f ~/.config/starship.toml ]] && cp ~/.config/starship.toml "$BACKUP_DIR/"
[[ -d ~/.config/alacritty ]] && cp -r ~/.config/alacritty "$BACKUP_DIR/"
[[ -d ~/.config/rofi ]] && cp -r ~/.config/rofi "$BACKUP_DIR/"
[[ -d ~/.config/zellij ]] && cp -r ~/.config/zellij "$BACKUP_DIR/"

echo -e "${GREEN}✓ Backup created at: $BACKUP_DIR${NC}"
echo ""

# Install configs using stow
echo -e "${YELLOW}Installing dotfiles...${NC}"
cd ~/dotfiles

stow starship
stow zsh
stow alacritty
stow rofi
stow zellij

echo -e "${GREEN}✓ Dotfiles installed!${NC}"
echo ""
echo -e "${YELLOW}Remember to:${NC}"
echo "  1. Install required fonts (JetBrainsMono Nerd Font)"
echo "  2. Reload shell: source ~/.zshrc"
echo "  3. Install Starship: curl -sS https://starship.rs/install.sh | sh"
echo "  4. Install Zellij: cargo install zellij"
echo ""
echo -e "${GREEN}Done! 🚀${NC}"
