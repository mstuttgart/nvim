-- A better annotation generator.
local plugin = {
  "danymat/neogen",
  dependencies = {
    "nvim-treesitter/nvim-treesitter",
    "L3MON4D3/LuaSnip",
  },
  keys = {
    {
      "<leader>cd",
      function()
        require("neogen").generate()
      end,
      mode = "n",
      desc = "Generate Documentation",
    },
  },
  opts = {
    enabled = true,
    snippet_engine = "luasnip",
    languages = {
      c = {
        template = {
          annotation_convention = "doxygen",
        },
      },
      cpp = {
        template = {
          annotation_convention = "doxygen",
        },
      },
      python = {
        template = {
          annotation_convention = "google_docstrings",
        },
      },
    },
  },
}

return plugin
