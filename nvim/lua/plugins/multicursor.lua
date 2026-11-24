return {
  "mg979/vim-visual-multi",
  event = "VeryLazy",
  init = function()
    vim.g.VM_mouse_mappings = 1
    vim.g.VM_maps = {
      ["Find Under"] = "<C-d>",
      ["Find Subword Under"] = "<C-d>",
      ["Select All"] = "<C-S-l>",
      ["Skip Region"] = "<C-k><C-d>",
      ["Remove Region"] = "<C-S-x>",
      ["Add Cursor Down"] = "<C-A-Down>",
      ["Add Cursor Up"] = "<C-A-Up>",
      ["Mouse Cursor"] = "<A-LeftMouse>",
    }
  end,
}
