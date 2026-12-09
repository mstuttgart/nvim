local options = {
    formatters_by_ft = {
        bash = {"shfmt"},
        c = {"clang-format"},
        cpp = {"clang-format"},
        lua = {"stylua"},
        meson = {"meson"},
        python = {"isort", "black"},
        rust = { "rust-analyzer" },
        toml = {"taplo"},
        xml = {"xmlformat"},
        yaml = {"prettier"},
    },
    -- Customizações de formatadores integradas diretamente no setup
    formatters = {
        xmlformat = {
            prepend_args = {"--blanks", "--indent", "4", "--selfclose"}
        },
        black = {
            prepend_args = {"--line-length", "120"}
        }
    }

    -- format_on_save = {
    --   -- These options will be passed to conform.format()
    --   timeout_ms = 500,
    --   lsp_fallback = true,
    -- },
}

return options
