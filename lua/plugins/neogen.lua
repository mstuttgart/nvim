require("neogen").setup({
  snippet_engine = "nvim",
})

vim.keymap.set("n", "<leader>cd", "<cmd>Neogen<cr>", {
  desc = "Generate documentation",
})
