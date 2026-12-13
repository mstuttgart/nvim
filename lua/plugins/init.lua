local plugins = {
  -- Appearance
  { src = "https://github.com/catppuccin/nvim", name = "catppuccin" },
  "https://github.com/neanias/everforest-nvim",
  "https://github.com/nvim-lualine/lualine.nvim",
  "https://github.com/akinsho/bufferline.nvim",

  -- Dependencies
  "https://github.com/nvim-lua/plenary.nvim",
  "https://github.com/nvim-tree/nvim-web-devicons",

  -- Navigation
  "https://github.com/nvim-telescope/telescope.nvim",
  "https://github.com/folke/which-key.nvim",
  "https://github.com/nvim-tree/nvim-tree.lua",

  -- Development
  "https://github.com/nvim-treesitter/nvim-treesitter",
  "https://github.com/neovim/nvim-lspconfig",
  "https://github.com/stevearc/conform.nvim",
  "https://github.com/windwp/nvim-autopairs",
  "https://github.com/nvim-mini/mini.indentscope",
  {
    src = "https://github.com/saghen/blink.cmp",
    version = vim.version.range("^1"),
  },

  -- Documentation
  "https://github.com/danymat/neogen",

  -- Git
  "https://github.com/lewis6991/gitsigns.nvim",
}

vim.pack.add(plugins, { load = true })

require("plugins.colorscheme")
require("plugins.lualine")
require("plugins.bufferline")
require("plugins.telescope")
require("plugins.nvim-tree")
require("plugins.treesitter")
require("plugins.completion")
require("plugins.lsp")
require("plugins.conform")
require("plugins.mini-indentscope")
require("plugins.nvim-autopairs")
require("plugins.neogen")
require("plugins.gitsigns")
require("plugins.which-key")
