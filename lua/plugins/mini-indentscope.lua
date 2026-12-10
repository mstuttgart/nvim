require("mini.indentscope").setup()

-- Disable indent scope in special buffers
vim.api.nvim_create_autocmd("FileType", {
  callback = function(args)
    if vim.bo[args.buf].buftype ~= "" then
      vim.b[args.buf].miniindentscope_disable = true
    end
  end,
})
