-- lua/plugins/colorscheme.lua

require("everforest").setup({
  transparent_background_level = 1,
  italics = true,
  disable_italic_comments = false,
})

require("catppuccin").setup({
  flavour = "mocha",
})

vim.cmd.colorscheme("catppuccin")
