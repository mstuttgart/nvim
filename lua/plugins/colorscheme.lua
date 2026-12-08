-- colorschemes
local plugins = {
  {
    "ellisonleao/gruvbox.nvim",
    name = "gruvbox",
    lazy = false, -- Tema ativo carregado imediatamente na inicialização
    priority = 1000,
  },
  {
    "neanias/everforest-nvim",
    name = "everforest",
    lazy = true, -- Carregado sob demanda (ex: :colorscheme everforest)
    config = function()
      require("everforest").setup {
        background = "medium",
        italics = true,
        transparent_background_level = 1,
        on_highlights = function(hl, _)
          hl.CurrentWord = { underline = true }
          hl.LspReferenceText = { underline = true }
          hl.LspReferenceRead = { underline = true }
          hl.LspReferenceWrite = { underline = true }
        end,
      }
      vim.cmd.colorscheme "everforest"
    end,
  },
}

return plugins
