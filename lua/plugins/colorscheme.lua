-- lua/plugins/colorscheme.lua

require("catppuccin").setup({
  flavour = "mocha",
  auto_integrations = true,
  transparent_background = true,
})

vim.cmd.colorscheme("catppuccin")
