-- Keymaps are automatically loaded on the VeryLazy event
-- Default keymaps: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/keymaps.lua

local map = vim.keymap.set
local ni = { "n", "i" }
local nv = { "n", "v" }

-- ========================
-- 🖱️ MOUSE
-- ========================
vim.o.mouse = "a"

-- ========================
-- 🚫 DESATIVAR HJKL
-- ========================
map("n", "h", "<Nop>")
map("n", "j", "<Nop>")
map("n", "k", "<Nop>")
map("n", "l", "<Nop>")

-- ========================
-- ⌨️ NAVEGAÇÃO
-- ========================
map("i", "<C-h>", "<Left>")
map("i", "<C-l>", "<Right>")
map("i", "<C-j>", "<Down>")
map("i", "<C-k>", "<Up>")

-- Palavras (no insert o Ctrl+setas já anda por palavra nativamente)
map("n", "<C-Left>", "b", { desc = "Previous word" })
map("n", "<C-Right>", "w", { desc = "Next word" })

-- Blocos
map("n", "<C-Up>", "{", { desc = "Previous block" })
map("n", "<C-Down>", "}", { desc = "Next block" })
map("i", "<C-Up>", "<C-o>{")
map("i", "<C-Down>", "<C-o>}")

-- Ctrl+Backspace / Ctrl+Delete apagam palavra
map("i", "<C-BS>", "<C-w>")
map("i", "<C-Del>", "<C-o>dw")

-- ========================
-- 🔙 UNDO / REDO
-- ========================
map("n", "<C-z>", "u")
map("i", "<C-z>", "<C-o>u")
map("n", "<C-S-z>", "<C-r>")
map("i", "<C-S-z>", "<C-o><C-r>")
map("n", "<C-y>", "<C-r>")
map("i", "<C-y>", "<C-o><C-r>")

-- ========================
-- 💾 SAVE / QUIT
-- ========================
map({ "n", "i", "v" }, "<C-s>", "<cmd>w<cr><esc>", { desc = "Save" })
map("n", "<C-k>s", "<cmd>wa<cr>", { desc = "Save all" })
map(ni, "<C-q>", "<cmd>qa<cr>", { desc = "Quit" })

-- ========================
-- 📋 COPY / CUT / PASTE / SELECT
-- ========================
map("n", "<C-c>", '"+yy', { desc = "Copy line" })
map("v", "<C-c>", '"+y', { desc = "Copy" })
map("n", "<C-x>", '"+dd', { desc = "Cut line" })
map("v", "<C-x>", '"+d', { desc = "Cut" })
map(nv, "<C-v>", '"+p', { desc = "Paste" })
map("i", "<C-v>", "<C-r><C-o>+", { desc = "Paste" })
map("c", "<C-v>", "<C-r>+")

map(ni, "<C-a>", "<Esc>ggVG", { desc = "Select all" })
map("n", "<C-l>", "V", { desc = "Select line" })
map("v", "<C-l>", "j", { desc = "Expand line selection" })

-- Tab / Shift+Tab indentam a seleção
map("v", "<Tab>", ">gv")
map("v", "<S-Tab>", "<gv")
map("n", "<C-]>", ">>", { desc = "Indent line" })
map("v", "<C-]>", ">gv")

-- ========================
-- 🪟 JANELAS / EDITOR GROUPS
-- ========================
map("n", "<A-Left>", "<C-w>h", { desc = "Left window" })
map("n", "<A-Right>", "<C-w>l", { desc = "Right window" })
map(ni, "<C-\\>", "<cmd>vsplit<cr>", { desc = "Split editor" })
map("n", "<C-1>", "<cmd>1wincmd w<cr>", { desc = "Focus editor group 1" })
map("n", "<C-2>", "<cmd>2wincmd w<cr>", { desc = "Focus editor group 2" })
map("n", "<C-3>", "<cmd>3wincmd w<cr>", { desc = "Focus editor group 3" })

-- Resize (Alt+Shift+setas)
map("n", "<A-S-Left>", "<cmd>vertical resize -3<cr>", { desc = "Resize left" })
map("n", "<A-S-Right>", "<cmd>vertical resize +3<cr>", { desc = "Resize right" })
map("n", "<A-S-Up>", "<cmd>resize -2<cr>", { desc = "Resize up" })
map("n", "<A-S-Down>", "<cmd>resize +2<cr>", { desc = "Resize down" })

-- ========================
-- 🔀 MOVER / COPIAR / APAGAR LINHA
-- ========================
map("n", "<A-Up>", "<cmd>m .-2<cr>==", { desc = "Move line up" })
map("n", "<A-Down>", "<cmd>m .+1<cr>==", { desc = "Move line down" })
map("i", "<A-Up>", "<Esc><cmd>m .-2<cr>==gi")
map("i", "<A-Down>", "<Esc><cmd>m .+1<cr>==gi")
map("v", "<A-Up>", ":m '<-2<cr>gv=gv")
map("v", "<A-Down>", ":m '>+1<cr>gv=gv")

-- Copy line up/down (Alt+Shift está no resize, então Ctrl+Shift)
map("n", "<C-S-Up>", "<cmd>copy .-1<cr>", { desc = "Copy line up" })
map("n", "<C-S-Down>", "<cmd>copy .<cr>", { desc = "Copy line down" })
map("i", "<C-S-Up>", "<cmd>copy .-1<cr>")
map("i", "<C-S-Down>", "<cmd>copy .<cr>")
map("v", "<C-S-Up>", ":copy '<-1<cr>gv", { desc = "Copy selection up" })
map("v", "<C-S-Down>", ":copy '>+0<cr>gv", { desc = "Copy selection down" })

map("n", "<C-S-k>", "dd", { desc = "Delete line" })
map("i", "<C-S-k>", "<C-o>dd")
map("n", "<C-S-d>", "yyp", { desc = "Duplicate line" })
map("i", "<C-S-d>", "<C-o>yy<C-o>p")
map("n", "<C-CR>", "o", { desc = "New line below" })
map("i", "<C-CR>", "<C-o>o")
map("n", "<C-S-CR>", "O", { desc = "New line above" })
map("i", "<C-S-CR>", "<C-o>O")

-- ========================
-- 📑 BUFFERS / TABS
-- ========================
map("n", "<Tab>", "<cmd>bnext<cr>", { desc = "Next buffer" })
map("n", "<S-Tab>", "<cmd>bprevious<cr>", { desc = "Previous buffer" })
map(ni, "<C-PageDown>", "<cmd>bnext<cr>", { desc = "Next editor" })
map(ni, "<C-PageUp>", "<cmd>bprevious<cr>", { desc = "Previous editor" })
map(ni, "<C-Tab>", "<cmd>bnext<cr>", { desc = "Next editor" })
map(ni, "<C-S-Tab>", "<cmd>bprevious<cr>", { desc = "Previous editor" })
map("n", "<C-k><C-x>", [[<cmd>keeppatterns %s/\s\+$//e<cr>]], { desc = "Trim trailing whitespace" })
map(ni, "<C-n>", "<cmd>enew<cr>", { desc = "New file" })
map("n", "<C-S-t>", "<cmd>e #<cr>", { desc = "Reopen closed editor" })

-- ========================
-- 🧹 FECHAR BUFFER
-- ========================
_G.close_buffer = function()
  local valid_buffers = 0

  for _, b in ipairs(vim.api.nvim_list_bufs()) do
    if vim.api.nvim_buf_is_valid(b) and vim.bo[b].buflisted then
      local buftype = vim.bo[b].buftype
      local filetype = vim.bo[b].filetype
      local bufname = vim.api.nvim_buf_get_name(b)

      if buftype == "" and filetype ~= "snacks_dashboard" and bufname ~= "" then
        valid_buffers = valid_buffers + 1
      end
    end
  end

  local should_open_dashboard = (valid_buffers <= 1)

  require("snacks").bufdelete()

  if should_open_dashboard then
    vim.schedule(function()
      vim.schedule(function()
        local buf = vim.api.nvim_get_current_buf()
        local win = vim.api.nvim_get_current_win()
        ---@diagnostic disable-next-line: missing-fields
        require("snacks.dashboard").open({ buf = buf, win = win })
      end)
    end)
  end
end

map("n", "<leader>bd", close_buffer, { desc = "Kill buffer" })
-- Ctrl+W fecha o buffer (substitui o prefixo de janelas <C-w>)
map("n", "<C-w>", close_buffer, { desc = "Close buffer" })
map("i", "<C-w>", "<Esc><cmd>lua close_buffer()<cr>")
map("n", "<C-k>w", function()
  Snacks.bufdelete.all()
end, { desc = "Close all buffers" })

-- ========================
-- 🔍 QUICK OPEN / PALETTE / SEARCH
-- ========================
map(ni, "<C-p>", function() Snacks.picker.files() end, { desc = "Find file" })
map(ni, "<C-S-p>", function() Snacks.picker.commands() end, { desc = "Command palette" })
map("n", "<F1>", function() Snacks.picker.commands() end, { desc = "Command palette" })
map(ni, "<C-e>", function() Snacks.picker.recent() end, { desc = "Recent files" })
map("n", "<C-r>", function() Snacks.picker.recent() end, { desc = "Open recent" })
map(ni, "<C-S-o>", function() Snacks.picker.lsp_symbols() end, { desc = "Go to symbol" })
map(ni, "<C-t>", function() Snacks.picker.lsp_workspace_symbols() end, { desc = "Go to symbol in workspace" })
map(ni, "<C-,>", function() Snacks.picker.files({ cwd = vim.fn.stdpath("config") }) end, { desc = "Settings" })
map("n", "<C-k><C-t>", function() Snacks.picker.colorschemes() end, { desc = "Color theme" })
map("n", "<C-k><C-s>", function() Snacks.picker.keymaps() end, { desc = "Keyboard shortcuts" })

map(ni, "<C-S-f>", function() Snacks.picker.grep() end, { desc = "Search in files" })
map(ni, "<C-f>", "<Esc>/", { desc = "Find in file" })
map("n", "<F3>", "n", { desc = "Find next" })
map("n", "<S-F3>", "N", { desc = "Find previous" })
map("n", "<C-h>", "<cmd>GrugFar<cr>", { desc = "Replace" })
map("n", "<C-S-h>", "<cmd>GrugFar<cr>", { desc = "Replace in files" })
map("n", "<C-g>", ":", { desc = "Go to line" })
map("n", "<C-S-\\>", "%", { desc = "Go to bracket" })

-- ========================
-- 🧭 SIDEBAR / PANELS
-- ========================
map(ni, "<C-b>", function() Snacks.explorer() end, { desc = "Toggle explorer" })
map(ni, "<C-S-e>", function() Snacks.explorer() end, { desc = "Toggle explorer" })
map(ni, "<C-S-g>", function() Snacks.lazygit() end, { desc = "Source control" })
map(ni, "<C-S-x>", "<cmd>Lazy<cr>", { desc = "Extensions" })
map(ni, "<C-S-m>", "<cmd>Trouble diagnostics toggle<cr>", { desc = "Problems" })
map({ "n", "i", "t" }, "<C-`>", function() Snacks.terminal.toggle() end, { desc = "Toggle terminal" })
map({ "n", "t" }, "<C-j>", function() Snacks.terminal.toggle() end, { desc = "Toggle panel" })
map({ "n", "i", "t" }, "<C-S-`>", function() Snacks.terminal.open() end, { desc = "New terminal" })
map("t", "<C-\\>", [[<C-\><C-n>]], { desc = "Exit terminal mode" })
map("n", "<C-k>z", function() Snacks.zen() end, { desc = "Zen mode" })
map(ni, "<A-z>", "<cmd>set wrap!<cr>", { desc = "Toggle word wrap" })

-- ========================
-- 💬 COMMENT (ctrl+/ ; alguns terminais mandam ctrl+_)
-- ========================
map("n", "<C-/>", "gcc", { remap = true, desc = "Toggle comment" })
map("n", "<C-_>", "gcc", { remap = true, desc = "Toggle comment" })
map("v", "<C-/>", "gcgv", { remap = true, desc = "Toggle comment" })
map("v", "<C-_>", "gcgv", { remap = true, desc = "Toggle comment" })
map("i", "<C-/>", "<C-o>gcc", { remap = true })
map("i", "<C-_>", "<C-o>gcc", { remap = true })
map("n", "<C-k><C-c>", "gcc", { remap = true, desc = "Comment line" })
map("v", "<C-k><C-c>", "gc", { remap = true, desc = "Comment selection" })
map("n", "<C-k><C-u>", "gcc", { remap = true, desc = "Uncomment line" })
map("v", "<C-k><C-u>", "gc", { remap = true, desc = "Uncomment selection" })
map("v", "<A-S-a>", "gc", { remap = true, desc = "Toggle block comment" })

-- ========================
-- 📂 FOLDING
-- ========================
map("n", "<C-S-[>", "zc", { desc = "Fold" })
map("n", "<C-S-]>", "zo", { desc = "Unfold" })
map("n", "<C-k><C-0>", "zM", { desc = "Fold all" })
map("n", "<C-k><C-j>", "zR", { desc = "Unfold all" })

-- ========================
-- 🧠 LSP
-- ========================
map("n", "gd", vim.lsp.buf.definition, { desc = "Go to Definition" })
map("n", "<F12>", vim.lsp.buf.definition, { desc = "Go to definition" })
map("n", "<C-F12>", vim.lsp.buf.implementation, { desc = "Go to implementation" })
map("n", "<S-F12>", function() Snacks.picker.lsp_references() end, { desc = "References" })
map("n", "<A-F12>", vim.lsp.buf.hover, { desc = "Peek definition" })
map("n", "<F2>", vim.lsp.buf.rename, { desc = "Rename symbol" })
map(ni, "<C-.>", vim.lsp.buf.code_action, { desc = "Code action" })
map("n", "<C-k><C-i>", vim.lsp.buf.hover, { desc = "Hover" })
map(ni, "<C-S-Space>", vim.lsp.buf.signature_help, { desc = "Signature help" })
map("n", "<F8>", function() vim.diagnostic.jump({ count = 1, float = true }) end, { desc = "Next problem" })
map("n", "<S-F8>", function() vim.diagnostic.jump({ count = -1, float = true }) end, { desc = "Previous problem" })
map({ "n", "i", "v" }, "<A-S-f>", function() LazyVim.format({ force = true }) end, { desc = "Format document" })

-- ========================
-- 📦 WHICH-KEY GROUPS
-- ========================
require("which-key").add({
  { "<leader>l", group = "LazyTools" },
  {
    "<leader>ld",
    function()
      Snacks.terminal("lazydocker")
    end,
    desc = "Lazydocker",
  },
})
