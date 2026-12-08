-- Configure mason to autoinstall linters and formatters
local plugins = {
  "WhoIsSethDaniel/mason-tool-installer.nvim",
  dependencies = {
    "mason-org/mason.nvim",
  },
  config = function()
    -- setup mason settings
    require("mason").setup {
      ui = {
        icons = {
          package_installed = "✓",
          package_pending = "➜",
          package_uninstalled = "✗",
        },
      },
    }

    require("mason-tool-installer").setup {
      ensure_installed = {
        -- lsp
        "bash-language-server",
        "clangd",
        "lemminx",
        "lua-language-server",
        "marksman",
        "mesonlsp",
        "pyright",

        -- linters
        "checkmake",
        "ruff", -- python lint
        "shellcheck",

        -- formatters
        "black",
        "clang-format",
        "isort",
        "shfmt",
        "stylua",
        "xmlformatter",
      },
    }
  end,
}

return plugins
