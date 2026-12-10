-- lua/plugins/colorscheme.lua

require("everforest").setup({
  transparent_background_level = 1,
  italics = true,
  disable_italic_comments = false,
})

vim.cmd.colorscheme("everforest")
