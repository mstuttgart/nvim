-- lua/plugins/colorscheme.lua

require("everforest").setup({
  transparent_background_level = 1,
  italics = true,
  disable_italic_comments = false,
})

require("catppuccin").setup({
  flavour = "mocha",
  auto_integrations = true,
  transparent_background = true,
})

vim.cmd.colorscheme("catppuccin")
