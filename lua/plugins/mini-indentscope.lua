require("mini.indentscope").setup()

local group = vim.api.nvim_create_augroup("UserIndentScope", { clear = true })

-- Disable indent scope in special buffers
vim.api.nvim_create_autocmd("FileType", {
  group = group,
  callback = function(args)
    if vim.bo[args.buf].buftype ~= "" then
      vim.b[args.buf].miniindentscope_disable = true
    end
  end,
})
