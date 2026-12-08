-- configure LSP
local plugins = {
  "neovim/nvim-lspconfig",
  event = "VeryLazy",
  dependencies = {
    "mason-org/mason.nvim",
    "WhoIsSethDaniel/mason-tool-installer.nvim",
    "hrsh7th/cmp-nvim-lsp",
  },
  config = function()
    -- 1. Configuração moderna de diagnósticos
    vim.diagnostic.config {
      underline = true,
      update_in_insert = false,
      virtual_text = { spacing = 4, prefix = "●" },
      severity_sort = true,
    }

    -- 2. Capabilities globais aplicadas a TODOS os servidores (*)
    local capabilities = vim.lsp.protocol.make_client_capabilities()
    capabilities = require("cmp_nvim_lsp").default_capabilities(capabilities)

    vim.lsp.config("*", {
      capabilities = capabilities,
    })

    -- 3. Configuração específica para o clangd
    vim.lsp.config("clangd", {
      cmd = {
        "clangd",
        "--background-index",
        "--clang-tidy",
        "--header-insertion=iwyu",
        "--completion-style=detailed",
      },
    })

    -- 4. Habilita todos os servidores desejados
    local servers = {
      "clangd",
      "mesonlsp",
      "pyright",
      "bashls",
      "lua_ls",
      "lemminx",
    }

    vim.lsp.enable(servers)
  end,
}

return plugins
