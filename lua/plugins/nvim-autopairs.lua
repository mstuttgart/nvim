-- autopairing of (){}[] etc
local plugin = {
  "windwp/nvim-autopairs",
  event = "InsertEnter",
  dependencies = {
    "hrsh7th/nvim-cmp",
  },
  opts = {
    check_ts = true, -- Usa o Treesitter para evitar fechar pares dentro de strings/comentários
    ts_config = {
      lua = { "string" },
      c = { "string_literal", "comment" },
      cpp = { "string_literal", "comment" },
    },
  },
  config = function(_, opts)
    require("nvim-autopairs").setup(opts)

    -- Integra com o nvim-cmp para inserir '(' automaticamente ao confirmar funções/métodos
    local ok, cmp = pcall(require, "cmp")
    if ok then
      local cmp_autopairs = require "nvim-autopairs.completion.cmp"
      cmp.event:on("confirm_done", cmp_autopairs.on_confirm_done())
    end
  end,
}

return plugin
