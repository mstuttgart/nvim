-- lua/plugins/init.lua
require('vim._core.ui2').enable()

-- ============================================================
-- Plugin specifications
-- ============================================================
local plugins = {
  -- --------------------------------------------------------
  -- Appearance
  -- --------------------------------------------------------
  { src = "https://github.com/neanias/everforest-nvim" },
  {
    src = "https://github.com/rcarriga/nvim-notify",
    name = "nvim-notify",
  },
  { src = "https://github.com/nvim-lualine/lualine.nvim" },

  -- --------------------------------------------------------
  -- Dependencies
  -- --------------------------------------------------------
  { src = "https://github.com/nvim-lua/plenary.nvim" },
  { src = "https://github.com/nvim-tree/nvim-web-devicons" },

  -- --------------------------------------------------------
  -- Navigation
  -- --------------------------------------------------------
  { src = "https://github.com/nvim-telescope/telescope.nvim" },
  { src = "https://github.com/folke/which-key.nvim", name = "which-key.nvim" },
  { src = "https://github.com/nvim-tree/nvim-tree.lua" },

  -- --------------------------------------------------------
  -- Syntax
  -- --------------------------------------------------------
  { src = "https://github.com/nvim-treesitter/nvim-treesitter" },

  -- --------------------------------------------------------
  -- LSP
  -- --------------------------------------------------------
  -- LSP
  { src = "https://github.com/neovim/nvim-lspconfig" },

  -- Mason
  { src = "https://github.com/mason-org/mason.nvim" },

  -- Formatting
  { src = "https://github.com/stevearc/conform.nvim" },

  -- Linting
  { src = "https://github.com/mfussenegger/nvim-lint" },

  -- --------------------------------------------------------
  -- Completion
  -- --------------------------------------------------------
  {
    src = "https://github.com/saghen/blink.cmp",
    version = vim.version.range("^1"),
  },
  { src = "https://github.com/L3MON4D3/LuaSnip" },

  -- --------------------------------------------------------
  -- Git
  -- --------------------------------------------------------
  { src = "https://github.com/lewis6991/gitsigns.nvim" },
  { src = "https://github.com/NeogitOrg/neogit" },
  { src = "https://github.com/sindrets/diffview.nvim" },

}

-- ============================================================
-- Install and load plugins
-- ============================================================
vim.pack.add(plugins, { load = true })

-- Appearance
require("plugins.colorscheme")
require("plugins.notify")
require("plugins.lualine")

-- Editor
require("plugins.telescope")
require("plugins.nvim-tree")
require("plugins.treesitter")

-- Development
require("plugins.mason")
require("plugins.completion")
require("plugins.lsp")
require("plugins.conform")
require("plugins.lint")

-- Git
require("plugins.git")
require("plugins.diffview")
require("plugins.neogit")

-- Keymap interface
require("plugins.which-key")

-- ============================================================
-- Installation and loading of plugins
-- ============================================================

-- Plugin status command
vim.api.nvim_create_user_command("PackStatus", function()
  for _, plugin in ipairs(vim.pack.get()) do
    local status = plugin.active and "[ACTIVE]" or "[INACTIVE]"

    print(status .. " " .. plugin.spec.name)
  end
end, {
  desc = "List managed plugins",
})

-- Plugin update command
vim.api.nvim_create_user_command("PackUpdate", function()
  vim.pack.update()
end, {
  desc = "Update managed plugins",
})

-- Plugin list command
vim.api.nvim_create_user_command("PackList", function()
  vim.print(vim.pack.get())
end, {
  desc = "List managed plugins",
})
