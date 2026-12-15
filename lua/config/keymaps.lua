local set = vim.keymap.set

-- Buffers
set("n", "<Tab>", "<cmd>bnext<cr>", {
  desc = "Next buffer",
})

set("n", "<S-Tab>", "<cmd>bprevious<cr>", {
  desc = "Previous buffer",
})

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

-- File explorer
set("n", "<leader>et", "<cmd>NvimTreeToggle<cr>", {
  desc = "Toggle explorer",
})

set("n", "<leader>ee", "<cmd>NvimTreeFindFile<cr>", {
  desc = "Reveal current file",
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
