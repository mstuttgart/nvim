local plugin = {
  "mfussenegger/nvim-lint",
  event = { "BufReadPre", "BufNewFile", "BufWritePost" },
  keys = {
    {
      "<leader>cl",
      function()
        require("lint").try_lint()
      end,
      mode = "n",
      desc = "Trigger linting for current file",
    },
  },
  config = function()
    local lint = require "lint"

    lint.linters_by_ft = {
      bash = { "shellcheck" },
      c = { "cppcheck" },
      cpp = { "cppcheck" },
      make = { "checkmake" },
      python = { "ruff" },
    }

    -- Ajusta argumentos do cppcheck para silenciar falsos positivos de headers do sistema
    local cppcheck = lint.linters.cppcheck
    cppcheck.args = {
      "--enable=warning,style,performance,portability",
      "--template={file}:{line}:{column}: [{id}] {severity}: {message}",
      "--inline-suppr",
      "--suppress=missingIncludeSystem",
      "--quiet",
    }

    local lint_augroup = vim.api.nvim_create_augroup("lint", { clear = true })

    -- Roda cppcheck e demais linters apenas ao abrir e ao salvar o arquivo
    vim.api.nvim_create_autocmd({ "BufEnter", "BufWritePost" }, {
      group = lint_augroup,
      callback = function()
        -- Evita rodar lint em buffers especiais (help, terminal, etc.)
        if vim.bo.buftype == "" then
          lint.try_lint()
        end
      end,
    })
  end,
}

return plugin
