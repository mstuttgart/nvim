local group = vim.api.nvim_create_augroup(
  "YankHighlight",
  { clear = true }
)

vim.api.nvim_create_autocmd("TextYankPost", {
  group = group,
  callback = function()
    vim.hl.on_yank({ timeout = 170 })
  end,
})
