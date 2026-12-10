local plugin = {
  "mfussenegger/nvim-lint",
  opts = function(_, opts)
    opts.linters_by_ft = {
      c = { "cppcheck" },
      cpp = { "cppcheck" },
      make = { "checkmake" },
      bash = { "shellcheck" },
      dockerfile = { "hadolint" },
      javascript = { "eslint_d" },
      javascriptreact = { "eslint_d" },
      markdown = { "markdownlint" },
      python = { "ruff" },
      yaml = { "yamllint" },
      toml = { "taplo" }
    }
  end,
}

return {}
