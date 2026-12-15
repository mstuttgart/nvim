local set = vim.keymap.set

-- Keep visual selection when indenting
set("x", "<", "<gv")
set("x", ">", ">gv")

-- Save file
set({ "n", "i", "x", "s" }, "<C-s>", "<cmd>w<cr><esc>", {
  desc = "Save file",
})

-- Diagnostics
set("n", "<leader>ld", vim.diagnostic.open_float, {
  desc = "Line diagnostics",
})

set("n", "<leader>dl", vim.diagnostic.setloclist, {
  desc = "Buffer diagnostics",
})

set("n", "<leader>dq", vim.diagnostic.setqflist, {
  desc = "Quickfix diagnostics",
})

set("n", "<leader>td", function()
  vim.diagnostic.enable(not vim.diagnostic.is_enabled())
end, {
  desc = "Toggle diagnostics",
})

-- Buffer management
vim.keymap.set("n", "<leader>bc", "<cmd>bdelete<cr>", {
  desc = "Close buffer",
})

vim.keymap.set("n", "<leader>br", "<cmd>BufferLineCloseRight<cr>", {
  desc = "Close buffers to the right",
})

vim.keymap.set("n", "<leader>bl", "<cmd>BufferLineCloseLeft<cr>", {
  desc = "Close buffers to the left",
})

vim.keymap.set("n", "<leader>bo", "<cmd>BufferLineCloseOthers<cr>", {
  desc = "Close other buffers",
})
