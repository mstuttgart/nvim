local wk = require("which-key")

wk.setup({
  preset = "modern",
  delay = 300,
  win = {
    border = "rounded",
    padding = { 1, 2 },
  },
  layout = {
    width = { min = 20 },
    spacing = 3,
  },
  icons = {
    mappings = false,
  },
  show_help = true,
  show_keys = true,
})

wk.add({
  { "<leader>b", group = "Buffers" },
  { "<leader>c", group = "Code" },
  { "<leader>d", group = "Diagnostics" },
  { "<leader>e", group = "Explorer" },
  { "<leader>g", group = "Git" },
  { "<leader>gh", group = "Hunks" },
  { "<leader>gb", group = "Buffer" },
  { "<leader>gd", group = "Diff" },
  { "<leader>gt", group = "Toggle" },
  { "<leader>l", group = "LSP" },
  { "<leader>p", group = "Packages" },
  { "<leader>n", group = "Notifications" },
  { "<leader>s", group = "Search" },
  { "<leader>t", group = "Toggle" },
  { "<leader>w", group = "Windows" },
})

vim.keymap.set("n", "<leader>?", function()
  wk.show({ global = false })
end, {
  desc = "Buffer local keymaps",
})
