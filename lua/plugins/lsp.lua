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

vim.lsp.config("*", {
  capabilities = require("blink.cmp").get_lsp_capabilities(),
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
  cmd = { "rustup", "run", "stable", "rust-analyzer" },
  settings = {
    ["rust-analyzer"] = {
      check = {
        command = "clippy",
      },
    },
  },
})

-- Python
vim.lsp.config("pyright", {
    cmd = { "pyright-langserver", "--stdio" },

    filetypes = { "python" },

    root_markers = {
        "pyrightconfig.json",
        "pyproject.toml",
        "setup.py",
        "setup.cfg",
        ".git",
    },

    settings = {
        pyright = {
            disableOrganizeImports = true,
        },

        python = {
            analysis = {
                autoSearchPaths = true,
                useLibraryCodeForTypes = true,
                diagnosticMode = "openFilesOnly",
            },
        },
    },
})

-- Ruff
vim.lsp.config("ruff", {
  cmd = function(dispatchers, config)
    local executable = "ruff"

    if config.root_dir then
      local local_ruff = vim.fs.joinpath(
        config.root_dir,
        ".venv",
        "bin",
        "ruff"
      )

      if vim.fn.executable(local_ruff) == 1 then
        executable = local_ruff
      end
    end

    return vim.lsp.rpc.start(
      { executable, "server" },
      dispatchers,
      { cwd = config.root_dir }
    )
  end,

  filetypes = { "python" },

  root_markers = {
    "pyproject.toml",
    "ruff.toml",
    ".ruff.toml",
    ".git",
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

    -- Prefer pyright hover documentation
    if client and client.name == "ruff" then
      client.server_capabilities.hoverProvider = false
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
  "rust_analyzer",
  "pyright",
  "ruff",
  "yamlls",
  "lua_ls",
  "ts_ls",
  "taplo",
})
