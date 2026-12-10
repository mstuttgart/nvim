require("mason").setup({
  ui = {
    border = "rounded",
  },
})

local packages = {
  -- C / C++
  "clangd",
  "clang-format",

  -- Bash
  "bash-language-server",
  "shellcheck",

  -- HTML / CSS
  "html-lsp",
  "css-lsp",
  "prettier",

  -- Python
  "basedpyright",
  "ruff",

  -- XML
  "lemminx",

  -- TOML
  "taplo",

  -- YAML
  "yaml-language-server",

  -- Lua
  "lua-language-server",
  "stylua",
}

-- Install configured development tools
vim.api.nvim_create_user_command("MasonInstallAll", function()
  vim.cmd("MasonInstall " .. table.concat(packages, " "))
end, {
  desc = "Install development tools",
})
