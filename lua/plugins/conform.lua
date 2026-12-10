-- Conform plugin configuration
local conform = require("conform")

conform.setup({
  formatters_by_ft = {
    c = { "clang_format" },
    cpp = { "clang_format" },
    html = { "prettier" },
    css = { "prettier" },
    rust = { "rustfmt" },
    python = { "ruff_format" },
    toml = { "taplo" },
    yaml = { "prettier" },
    lua = { "stylua" },
    -- Complementares
    json = { "prettier" },
    jsonc = { "prettier" },
    markdown = { "prettier" },
    xml = {},
  },
  default_format_opts = {
    lsp_format = "fallback",
  },
  format_on_save = function(bufnr)
    if vim.g.disable_autoformat
      or vim.b[bufnr].disable_autoformat then
      return
    end

    if vim.bo[bufnr].buftype ~= "" then
      return
    end

    local ft = vim.bo[bufnr].filetype

    if conform.formatters_by_ft[ft] == nil then
      return
    end

    return {
      timeout_ms = 2000,
      lsp_format = "fallback",
    }
  end,
  notify_on_error = true,
  notify_no_formatters = true,
})

vim.keymap.set({ "n", "v" }, "<leader>cf", function()
  conform.format({
    async = true,
    lsp_format = "fallback",
  })
end, {
  desc = "Format code",
})

vim.api.nvim_create_user_command(
  "FormatDisable",
  function(args)
    if args.bang then
      vim.b.disable_autoformat = true
    else
      vim.g.disable_autoformat = true
    end
  end,
  { bang = true }
)

vim.api.nvim_create_user_command(
  "FormatEnable",
  function()
    vim.b.disable_autoformat = false
    vim.g.disable_autoformat = false
  end,
  {}
)
