# My Dotfiles

My personal Ubuntu development environment.

## Setup

- Terminal: Ghostty, `T3 LazyVim` theme (T3 Code dark base + LazyVim's tokyonight moon palette), with an animated pixel night sky shader behind the text: dark sky, dim stars and a rare shooting star
- T3 Code: `LazyVim (Tokyo Night Moon)` custom theme, with a dark night sky, dim stars, a rare shooting star and a pixel city skyline scrolling along the bottom
- Font: JetBrainsMono Nerd Font
- Shell: Zsh with Oh My Zsh (`dracula` theme) and Zinit (syntax highlighting, autosuggestions, completions)
- Editor: Neovim (LazyVim) with VS Code keybindings
- Lazygit, Lazydocker, tmux and fzf: tokyonight moon colors (fzf on Ctrl+R / Ctrl+T / Alt+C, tmux with a 24h clock and no hostname)
- GNOME: Yaru blue dark with the blue accent color
- Wallpaper: `moon.png`, a starry night with a crescent moon in the tokyonight moon colors, on the desktop and lock screen
- System info: fastfetch with the Tux logo, colored to match the theme. Shows only OS, kernel, DE, shell, terminal, CPU and memory (no username, hostname, IP or hardware model), so it's safe to screenshot

The fastfetch logo is fastfetch's built-in `linux_small` Tux, with a blue outline, white belly and yellow feet:

```
    ___
   (.. \
   (<> |
  //  \ \
 ( |  | /|
_/\ __)/_)
\/-____\/
```

The wallpaper (`wallpapers/moon.png`):

![Starry night wallpaper with a crescent moon, in tokyonight moon colors](wallpapers/moon.png)

## Screenshots

Ghostty, with the night sky shader behind the text (the moon is the wallpaper, showing through the window):

![Ghostty running fastfetch over a dark pixel night sky with dim stars](screenshots/ghostty.png)

T3 Code with the `LazyVim (Tokyo Night Moon)` theme: night sky, stars and the pixel city along the bottom:

![T3 Code with a dark starry sky and a pixel city skyline along the bottom](screenshots/t3-code.png)

## Structure

- `ghostty/`: terminal config, themes (`T3 Dark`, `T3 LazyVim`) and `shaders/night-sky.glsl` (the animated background; its knobs are at the top of the file)
- `t3/themes/`: T3 Code custom theme (colors plus the CSS for the animated background). `install.sh` copies it instead of linking it, because T3 doesn't load a symlinked theme; re-run it after editing the theme here
- `zsh/`: `.zshrc`
- `nvim/`: Neovim (LazyVim) config
- `lazygit/`, `lazydocker/`: TUI color themes
- `tmux/`: `tmux.conf` with the tokyonight status bar
- `wallpapers/`: desktop wallpaper (set by `install.sh`)
- `screenshots/`: the images in this README
- `fastfetch/`: fastfetch config (runs on every new terminal from `.zshrc`)

## Install

```sh
git clone https://github.com/MorettiLeonardo/dotfiles.git ~/projects/dotfiles
~/projects/dotfiles/install.sh
```

`install.sh` symlinks each config into place and moves any existing file to `<name>.backup`.
