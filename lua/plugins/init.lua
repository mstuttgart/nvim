return {
    {
        "stevearc/conform.nvim",
        event = {"BufReadPre", "BufNewFile", "BufWritePre"},
        cmd = {"ConformInfo", "AutoFormatToggle"},
        keys = {
            {
                "<leader>cf",
                function()
                    require("conform").format {
                        lsp_format = "never",
                        async = true,
                        timeout_ms = 5000
                    }
                end,
                mode = {"n", "v"},
                desc = "Format file or range"
            }, {
                "<leader>cF",
                "<cmd>AutoFormatToggle<cr>",
                mode = {"n"},
                desc = "Toggle autoformat-on-save"
            }
        },
        opts = require "configs.conform"
    }, -- These are some examples, uncomment them if you want to see them work!
    {
        "neovim/nvim-lspconfig",
        config = function() require "configs.lspconfig" end
    }, -- Configure lint
    {
        "mfussenegger/nvim-lint",
        event = {"BufReadPre", "BufNewFile", "BufWritePost"},
        config = function() require "configs.lint" end
    }, -- Treesitter configuration
    {"nvim-treesitter/nvim-treesitter", opts = require "configs.treesitter"},

    -- Configure nvimtree
    {
        "nvim-tree/nvim-tree.lua",
        version = "*",
        lazy = false, -- Recomendado pela doc oficial do nvim-tree
        dependencies = {"nvim-tree/nvim-web-devicons"},
        keys = {
            {"<leader>ef", "<cmd>NvimTreeFocus<CR>", desc = "Focus NvimTree"},
            {"<leader>et", "<cmd>NvimTreeToggle<CR>", desc = "Toggle NvimTree"},
            {
                "<leader>ee",
                "<cmd>NvimTreeFindFile<CR>",
                desc = "NvimTree open with current File"
            },
            {
                "<leader>er",
                "<cmd>NvimTreeRefresh<CR>",
                desc = "NvimTree Refresh"
            },
            {
                "<leader>ec",
                "<cmd>NvimTreeCollapse<CR>",
                desc = "Collapse NvimTree"
            }
        },
        opts = require "configs.nvimtree"
    }, 
    -- mason-tool-installer setup
    {
        "WhoIsSethDaniel/mason-tool-installer.nvim",
        dependencies = {"mason-org/mason.nvim"},
        config = function()
            -- setup mason settings
            require("mason").setup {
                ui = {
                    icons = {
                        package_installed = "✓",
                        package_pending = "➜",
                        package_uninstalled = "✗"
                    }
                }
            }

            require("mason-tool-installer").setup {
                ensure_installed = {
                    -- lsp
                    "bash-language-server",
                    "clangd", 
                    "docker-compose-language-service",
                    "dockerfile-language-server",
                    "lemminx",
                    "lua-language-server", 
                    "marksman", 
                    "mesonlsp", 
                    "pyright",
                    "rust-analyzer",
                    "taplo",

                    -- linters
                    "checkmake", 
                    "ruff", -- python lint
                    "shellcheck", -- formatters
                    "black", 
                    "clang-format", 
                    "isort", 
                    "rustfmt",
                    "shfmt", 
                    "stylua",
                    "taplo",
                    "xmlformatter",

                    -- formatters
                    "black",
                    "isort",
                    "prettier",
                    "stylua",
                    "yamlfmt",
                    "taplo",
                    "xmlformatter",
                }
            }
        end
    }
}
