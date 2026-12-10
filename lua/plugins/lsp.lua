-- lua/plugins/lsp.lua

-- Completion capabilities
vim.lsp.config("*", {
  capabilities = require("blink.cmp").get_lsp_capabilities(),
})

-- Diagnostics
vim.diagnostic.config({
  virtual_text = true,
  signs = true,
  underline = true,
  update_in_insert = false,
  severity_sort = true,
  float = {
    border = "rounded",
    source = "if_many",
  },
})

-- C / C++
vim.lsp.config("clangd", {
  cmd = {
    "clangd",
    "--background-index",
    "--clang-tidy",
    "--completion-style=detailed",
  },
})

-- HTML
vim.lsp.config("html", {
  init_options = {
    provideFormatter = false,
  },
})

-- CSS
vim.lsp.config("cssls", {
  settings = {
    css = { validate = true },
    scss = { validate = true },
    less = { validate = true },
  },
})

-- Rust
vim.lsp.config("rust_analyzer", {
  settings = {
    ["rust-analyzer"] = {
      cargo = {
        allFeatures = true,
      },
      check = {
        command = "clippy",
      },
      procMacro = {
        enable = true,
      },
    },
  },
})

-- Python
vim.lsp.config("basedpyright", {
  settings = {
    basedpyright = {
      disableOrganizeImports = true,
      analysis = {
        typeCheckingMode = "standard",
        diagnosticMode = "openFilesOnly",
        autoSearchPaths = true,
        useLibraryCodeForTypes = true,
      },
    },
  },
})

-- YAML
vim.lsp.config("yamlls", {
  settings = {
    yaml = {
      validate = true,
      hover = true,
      completion = true,
      format = {
        enable = false,
      },
    },
  },
})

-- Lua
vim.lsp.config("lua_ls", {
  settings = {
    Lua = {
      runtime = {
        version = "LuaJIT",
      },
      diagnostics = {
        globals = { "vim" },
      },
      workspace = {
        checkThirdParty = false,
        library = {
          vim.env.VIMRUNTIME,
        },
      },
      telemetry = {
        enable = false,
      },
      format = {
        enable = false,
      },
    },
  },
})

-- Enable language servers
vim.lsp.enable({
  "clangd",
  "bashls",
  "html",
  "cssls",
  "rust_analyzer",
  "basedpyright",
  "ruff",
  "lemminx",
  "taplo",
  "yamlls",
  "lua_ls",
})

-- Buffer-local keymaps
vim.api.nvim_create_autocmd("LspAttach", {
  group = vim.api.nvim_create_augroup(
    "UserLspAttach",
    { clear = true }
  ),
  callback = function(args)
    local client = vim.lsp.get_client_by_id(
      args.data.client_id
    )

    if not client then
      return
    end

    -- Use Basedpyright for Python hover documentation.
    if client.name == "ruff" then
      client.server_capabilities.hoverProvider = false
    end

    local function map(lhs, rhs, desc)
      vim.keymap.set("n", lhs, rhs, {
        buffer = args.buf,
        silent = true,
        desc = desc,
      })
    end

    map(
      "gd",
      vim.lsp.buf.definition,
      "Go to definition"
    )

    map(
      "gD",
      vim.lsp.buf.declaration,
      "Go to declaration"
    )

    map(
      "gi",
      vim.lsp.buf.implementation,
      "Go to implementation"
    )

    map(
      "K",
      vim.lsp.buf.hover,
      "Hover documentation"
    )

    map(
      "<leader>lr",
      vim.lsp.buf.rename,
      "Rename symbol"
    )

    map(
      "<leader>la",
      vim.lsp.buf.code_action,
      "Code action"
    )

    map(
      "<leader>ls",
      vim.lsp.buf.signature_help,
      "Signature help"
    )

    map(
      "<leader>lf",
      vim.lsp.buf.references,
      "Find references"
    )

    map(
      "<leader>lt",
      vim.lsp.buf.type_definition,
      "Type definition"
    )

    map(
      "<leader>ld",
      vim.diagnostic.open_float,
      "Line diagnostics"
    )

    map(
      "<leader>li",
      "<cmd>LspInfo<cr>",
      "LSP information"
    )
  end,
})
