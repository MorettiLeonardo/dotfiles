-- Options are automatically loaded before lazy.nvim startup
-- Default options that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/options.lua
-- Add any additional options here

-- VSCode-style selection: Shift+arrows/Home/End select, plain arrows stop selecting
vim.opt.keymodel = "startsel,stopsel"
vim.opt.selection = "exclusive"

-- Copilot as VSCode-style ghost text (Tab accepts), not inside the completion menu
vim.g.ai_cmp = false
