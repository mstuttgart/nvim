local plugin = {
  "stevearc/conform.nvim",
  event = { "BufReadPre", "BufNewFile", "BufWritePre" },
  cmd = { "ConformInfo", "AutoFormatToggle" },
  keys = {
    {
      "<leader>cf",
      function()
        require("conform").format {
          lsp_format = "never",
          async = true,
          timeout_ms = 5000,
        }
      end,
      mode = { "n", "v" },
      desc = "Format file or range",
    },
    {
      "<leader>cF",
      "<cmd>AutoFormatToggle<cr>",
      mode = { "n" },
      desc = "Toggle autoformat-on-save",
    },
  },
  config = function()
    local conform = require "conform"

    -- Autoformat desativado por padrão
    vim.g.disable_autoformat = true

    conform.setup {
      formatters_by_ft = {
        bash = { "shfmt" },
        c = { "clang-format" },
        cpp = { "clang-format" },
        lua = { "stylua" },
        meson = { "meson" },
        python = { "isort", "black" },
        toml = { "taplo" },
        xml = { "xmlformat" },
        yaml = { "prettier" },
      },

      -- Customizações de formatadores integradas diretamente no setup
      formatters = {
        xmlformat = {
          prepend_args = { "--blanks", "--indent", "4", "--selfclose" },
        },
        black = {
          prepend_args = { "--line-length", "120" },
        },
      },

      format_on_save = function(bufnr)
        local disabled = vim.b[bufnr].disable_autoformat
        if disabled == nil then
          disabled = vim.g.disable_autoformat
        end
        if disabled then
          return
        end
        return { timeout_ms = 500, lsp_format = "fallback" }
      end,
    }

    vim.api.nvim_create_user_command("AutoFormatToggle", function(args)
      if args.bang then
        -- AutoFormatToggle! alterna apenas para o buffer atual
        local disabled = vim.b.disable_autoformat
        if disabled == nil then
          disabled = vim.g.disable_autoformat
        end
        vim.b.disable_autoformat = not disabled
        vim.notify("Buffer autoformat: " .. (vim.b.disable_autoformat and "OFF" or "ON"))
      else
        vim.g.disable_autoformat = not vim.g.disable_autoformat
        vim.notify("Global autoformat: " .. (vim.g.disable_autoformat and "OFF" or "ON"))
      end
    end, {
      desc = "Toggle autoformat-on-save",
      bang = true,
    })
  end,
}

return plugin
