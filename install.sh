#!/bin/bash

DOTFILES="$HOME/projects/dotfiles"

link_file() {
    local source="$1"
    local target="$2"

    mkdir -p "$(dirname "$target")"

    if [ -e "$target" ] && [ ! -L "$target" ]; then
        mv "$target" "$target.backup"
    fi

    ln -sfn "$source" "$target"

    echo "Linked: $target"
}

link_file "$DOTFILES/ghostty/config" \
    "$HOME/.config/ghostty/config"

link_file "$DOTFILES/ghostty/themes" \
    "$HOME/.config/ghostty/themes"

# the config loads shaders/night-sky.glsl relative to ~/.config/ghostty
link_file "$DOTFILES/ghostty/shaders" \
    "$HOME/.config/ghostty/shaders"

# T3 Code custom theme (pick "LazyVim (Tokyo Night Moon)" in T3's theme settings).
# Copied, not linked: T3 does not load a symlinked theme. Re-run after editing it here.
mkdir -p "$HOME/.t3/userdata/themes"
cp --remove-destination "$DOTFILES/t3/themes/lazyvim.json" "$HOME/.t3/userdata/themes/lazyvim.json"
echo "Copied: $HOME/.t3/userdata/themes/lazyvim.json"

link_file "$DOTFILES/zsh/.zshrc" \
    "$HOME/.zshrc"

link_file "$DOTFILES/nvim" \
    "$HOME/.config/nvim"

link_file "$DOTFILES/fastfetch" \
    "$HOME/.config/fastfetch"

link_file "$DOTFILES/lazygit" \
    "$HOME/.config/lazygit"

link_file "$DOTFILES/lazydocker" \
    "$HOME/.config/lazydocker"

link_file "$DOTFILES/tmux" \
    "$HOME/.config/tmux"

# GNOME accent: blue, to match the blue cursor and logos
gsettings set org.gnome.desktop.interface accent-color blue
gsettings set org.gnome.desktop.interface gtk-theme Yaru-blue-dark
gsettings set org.gnome.desktop.interface icon-theme Yaru-blue-dark

# Wallpaper (GNOME): desktop light/dark mode + lock screen
gsettings set org.gnome.desktop.background picture-uri "file://$DOTFILES/wallpapers/moon.png"
gsettings set org.gnome.desktop.background picture-uri-dark "file://$DOTFILES/wallpapers/moon.png"
gsettings set org.gnome.desktop.screensaver picture-uri "file://$DOTFILES/wallpapers/moon.png"

echo "Dotfiles installed!"
