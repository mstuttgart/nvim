local wk = require("which-key")

wk.setup({
  preset = "classic",
  delay = 300,
  icons = {
    mappings = false,
  },
})

wk.add({
  { "<leader>b", group = "Buffers" },
  { "<leader>c", group = "Code" },
  { "<leader>d", group = "Diagnostics" },
  { "<leader>e", group = "Explorer" },
  { "<leader>g", group = "Git" },
  { "<leader>gh", group = "Hunks" },
  { "<leader>gt", group = "Toggle" },
  { "<leader>l", group = "LSP" },
  { "<leader>s", group = "Search" },
  { "<leader>t", group = "Toggle" },
})
