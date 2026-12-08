return {
    {
        "stevearc/conform.nvim",
        event = 'BufWritePre', -- uncomment for format on save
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
    }
}
