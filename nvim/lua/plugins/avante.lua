return {
  "yetone/avante.nvim",
  event = "VeryLazy",
  version = false,
  -- ponytail: last commit supporting nvim 0.11 (76cda3f bumped to 0.12); drop this pin after upgrading nvim
  commit = "7f90a3390e0342957ac0b36414e06c2acf1f60b3",
  opts = {
    provider = "claude", -- or "openai", "azure", etc.
    input = { provider = "snacks" },
  },
  build = "bash ./build.sh",
  dependencies = {
    "nvim-treesitter/nvim-treesitter",
    "nvim-lua/plenary.nvim",
    "MunifTanjim/nui.nvim",
    { "ColinKennedy/mega.cmdparse", dependencies = { "ColinKennedy/mega.logging" } },
    "folke/snacks.nvim",
    "nvim-tree/nvim-web-devicons",
    "zbirenbaum/copilot.lua", -- if you use copilot provider
  },
}
