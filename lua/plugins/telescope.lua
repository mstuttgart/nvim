-- lua/plugins/telescope.lua
local telescope = require("telescope")

telescope.setup({
  defaults = {
    file_ignore_patterns = {
      "%.git/",
      "%.venv/",
      "__pycache__/",
      "%.pytest_cache/",
      "%.mypy_cache/",
      "%.ruff_cache/",
      "node_modules/",
    },

    layout_config = {
      horizontal = {
        preview_width = 0.55,
      },
    },
  },

  pickers = {
    find_files = {
      hidden = true,
    },

    live_grep = {
      additional_args = function()
        return {
          "--hidden",
          "--glob",
          "!.git/**",
        }
      end,
    },
  },
})

local pickers = require("telescope.builtin")

vim.keymap.set("n", "<leader>sp", pickers.builtin, { desc = "Search Builtin Pickers" })
vim.keymap.set("n", "<leader>sb", pickers.buffers, { desc = "Search Buffers" })
vim.keymap.set("n", "<leader>ss", pickers.lsp_document_symbols, { desc = "Search Symbols" })
vim.keymap.set("n", "<leader>sd", pickers.diagnostics, { desc = "Search Diagnostics" })
vim.keymap.set("n", "<leader>sf", pickers.find_files, { desc = "Search Files" })
vim.keymap.set("n", "<leader>sw", pickers.grep_string, { desc = "Search Current Word" })
vim.keymap.set("n", "<leader>sg", pickers.live_grep, { desc = "Search by Grep" })
vim.keymap.set("n", "<leader>sr", pickers.resume, { desc = "Search Resume" })

vim.keymap.set("n", "<leader>sh", pickers.help_tags, { desc = "Search Help" })
vim.keymap.set("n", "<leader>sm", pickers.man_pages, { desc = "Search Manuals" })

vim.keymap.set("n", "<leader>sk", pickers.keymaps, { desc = "Search Keymaps" })
vim.keymap.set("n", "<leader>sc", pickers.commands, { desc = "Search Commands" })
vim.keymap.set("n", "<leader>so", pickers.oldfiles, { desc = "Search Recent Opened Files" })
vim.keymap.set("n", "<leader>s/", pickers.current_buffer_fuzzy_find({ desc = "Search Current Buffer" }))
