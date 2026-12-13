local ts = require("nvim-treesitter")

local parsers = {
  "bash",
  "c",
  "cpp",
  "css",
  "html",
  "javascript",
  "json",
  "lua",
  "markdown",
  "markdown_inline",
  "meson",
  "python",
  "query",
  "rust",
  "toml",
  "tsx",
  "typescript",
  "vim",
  "vimdoc",
  "xml",
  "yaml",
}

-- Install configured parsers
vim.api.nvim_create_user_command("TSInstallAll", function()
  ts.install(parsers)
end, {
  desc = "Install Treesitter parsers",
})

-- Enable native Treesitter highlighting
vim.api.nvim_create_autocmd("FileType", {
  group = vim.api.nvim_create_augroup("UserTreesitter", { clear = true }),
  callback = function(args)
    pcall(vim.treesitter.start, args.buf)
  end,
})
