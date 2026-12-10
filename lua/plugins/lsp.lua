-- Completion capabilities

-- Diagnostics
vim.diagnostic.config({
  virtual_text = true,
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
  },
})

-- Rust
vim.lsp.config("rust_analyzer", {
  settings = {
    ["rust-analyzer"] = {
      check = {
        command = "clippy",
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
        library = { vim.env.VIMRUNTIME },
      },
      telemetry = {
        enable = false,
      },
    },
  },
})

-- Bash
vim.lsp.config("bashls", {
  settings = {
    bashIde = {
      shellcheckPath = "shellcheck",
    },
  },
})

-- LSP attachment
vim.api.nvim_create_autocmd("LspAttach", {
  group = vim.api.nvim_create_augroup("UserLspAttach", {
    clear = true,
  }),
  callback = function(args)
    local client = vim.lsp.get_client_by_id(args.data.client_id)

    -- Prefer Basedpyright hover documentation
    if client and client.name == "ruff" then
      client.server_capabilities.hoverProvider = false
    end

    if client and client:supports_method("textDocument/completion") then
      vim.lsp.completion.enable(true, client.id, args.buf, {
        autotrigger = true,
      })
    end

    local function map(lhs, rhs, desc)
      vim.keymap.set("n", lhs, rhs, {
        buffer = args.buf,
        desc = desc,
      })
    end

    map("gd", vim.lsp.buf.definition, "Go to definition")
    map("gD", vim.lsp.buf.declaration, "Go to declaration")
    map("<leader>ls", vim.lsp.buf.signature_help, "Signature help")
  end,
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
