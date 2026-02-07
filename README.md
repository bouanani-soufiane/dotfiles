# My Dotfiles 🎨

My personal configuration files for a beautiful and productive development environment.

![Starship](https://img.shields.io/badge/Prompt-Starship-blue)
![Zellij](https://img.shields.io/badge/Multiplexer-Zellij-green)
![Alacritty](https://img.shields.io/badge/Terminal-Alacritty-orange)

## 🖼️ Preview

Beautiful Catppuccin Mocha themed development environment with:
- **Terminal**: Alacritty with transparency
- **Prompt**: Starship with powerline arrows
- **Multiplexer**: Zellij (tmux-compatible)
- **Launcher**: Rofi
- **Shell**: Zsh with Oh My Zsh

## 📦 What's Inside
```
dotfiles/
├── starship/      # Starship prompt config
├── zsh/           # Zsh configuration
├── alacritty/     # Alacritty terminal config
├── rofi/          # Rofi app launcher
└── zellij/        # Zellij multiplexer configs
```

## 🚀 Installation

### Prerequisites
```bash
# Ubuntu
sudo apt install git stow zsh alacritty rofi

# Install Starship
curl -sS https://starship.rs/install.sh | sh

# Install Zellij
cargo install zellij
# or
wget https://github.com/zellij-org/zellij/releases/latest/download/zellij-x86_64-unknown-linux-musl.tar.gz
tar -xzf zellij-x86_64-unknown-linux-musl.tar.gz
sudo mv zellij /usr/local/bin/
```

### Quick Install (GNU Stow)
```bash
# Clone this repo
git clone https://github.com/YOUR_USERNAME/dotfiles.git ~/dotfiles
cd ~/dotfiles

# Install all configs
stow */

# Or install individually
stow starship
stow zsh
stow alacritty
stow rofi
stow zellij
```

### Manual Install
```bash
# Copy configs manually
cp ~/dotfiles/starship/.config/starship.toml ~/.config/
cp ~/dotfiles/zsh/.zshrc ~/
cp -r ~/dotfiles/alacritty/.config/alacritty ~/.config/
cp -r ~/dotfiles/rofi/.config/rofi ~/.config/
cp -r ~/dotfiles/zellij/.config/zellij ~/.config/

# Reload shell
source ~/.zshrc
```

## 🎨 Theme

Using **Catppuccin Mocha** across all applications for a consistent look.

## ⌨️ Key Bindings

### Zellij (Prefix: Ctrl-b)

| Keys | Action |
|------|--------|
| `Ctrl-b %` | Split vertical |
| `Ctrl-b "` | Split horizontal |
| `Ctrl-b h/j/k/l` | Navigate panes |
| `Ctrl-b [` | Copy mode |
| `Ctrl-b d` | Detach |

### Zsh Aliases

| Alias | Command |
|-------|---------|
| `zjs` | Launch Zellij with Spring layout |
| `gs` | Git status |
| `dps` | Docker ps |
| `mvnrun` | Maven Spring Boot run |

## 🔧 Customization

Edit configs in `~/dotfiles/` then:
```bash
cd ~/dotfiles
stow -R <package>  # Restow to apply changes
```

## 📝 Notes

- Fonts: JetBrainsMono Nerd Font or CaskaydiaCove Nerd Font
- Shell: Zsh with Oh My Zsh
- Terminal opacity: 95%

