-- Conform plugin configuration
local conform = require("conform")

conform.setup({
  formatters_by_ft = {
    c = { "clang_format" },
    cpp = { "clang_format" },
    html = { "prettier" },
    css = { "prettier" },
    javascript = { "prettier"},
    javascriptreact = { "prettier"},
    typescript = { "prettier"},
    typescriptreact = { "prettier"},
    rust = { "rustfmt" },
    python = { "ruff_format" },
    toml = { "taplo" },
    yaml = { "prettier" },
    lua = { "stylua" },
    json = { "prettier" },
    jsonc = { "prettier" },
    markdown = { "prettier" },
  },
  default_format_opts = {
    lsp_format = "fallback",
  },
  notify_on_error = true,
  notify_no_formatters = true,
})

-- Manual formatting
vim.keymap.set({ "n", "v" }, "<leader>cf", function()
  conform.format({ async = true })
end, {
  desc = "Format code",
})
