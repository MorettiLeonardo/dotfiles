# My Dotfiles

My personal Ubuntu development environment.

## Setup

- Terminal: Ghostty, `T3 LazyVim` theme (T3 Code dark base + LazyVim's tokyonight moon palette)
- Font: JetBrainsMono Nerd Font
- Shell: Zsh with Oh My Zsh (`dracula` theme) and Zinit (syntax highlighting, autosuggestions, completions)
- Editor: Neovim (LazyVim) with VS Code keybindings

## Structure

- `ghostty/`: terminal config and themes (`T3 Dark`, `T3 LazyVim`)
- `zsh/`: `.zshrc`
- `nvim/`: Neovim (LazyVim) config

## Install

```sh
git clone https://github.com/MorettiLeonardo/dotfiles.git ~/projects/dotfiles
~/projects/dotfiles/install.sh
```

`install.sh` symlinks each config into place and moves any existing file to `<name>.backup`.
