-- Git integration for buffers
local plugin = {
  "lewis6991/gitsigns.nvim",
  event = { "BufReadPre", "BufNewFile" },
  opts = {
    on_attach = function(bufnr)
      local gs = require "gitsigns"

      local function map(mode, l, r, opts)
        opts = opts or {}
        opts.buffer = bufnr
        vim.keymap.set(mode, l, r, opts)
      end

      -- Navegação entre blocos modificados (hunks)
      map("n", "]c", function()
        if vim.wo.diff then
          vim.cmd.normal { "]c", bang = true }
        else
          gs.nav_hunk "next"
        end
      end, { desc = "Next Git Hunk" })

      map("n", "[c", function()
        if vim.wo.diff then
          vim.cmd.normal { "[c", bang = true }
        else
          gs.nav_hunk "prev"
        end
      end, { desc = "Prev Git Hunk" })

      -- Actions (integradas ao seu grupo <leader>g do which-key)
      map("n", "<leader>gt", function()
        gs.blame_line { full = true }
      end, { desc = "Toggle Git Blame" })

      map("n", "<leader>gd", gs.diffthis, { desc = "Diff This" })
      map("n", "<leader>gp", gs.preview_hunk, { desc = "Preview Hunk" })
      map("n", "<leader>gr", gs.reset_hunk, { desc = "Reset Hunk" })
    end,
  },
}

return plugin
