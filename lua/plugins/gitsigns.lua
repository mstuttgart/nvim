local gs = require("gitsigns")

gs.setup({
  current_line_blame = true,
  current_line_blame_opts = {
    virt_text_pos = "right_align",
  },
  current_line_blame_formatter = "<author>, <author_time:%R> - <summary>",
  preview_config = {
    border = "rounded",
  },
  on_attach = function(bufnr)
    local function map(lhs, rhs, desc)
      vim.keymap.set("n", lhs, rhs, {
        buffer = bufnr,
        desc = desc,
      })
    end

    map("]h", function()
      gs.nav_hunk("next")
    end, "Next Git hunk")

    map("[h", function()
      gs.nav_hunk("prev")
    end, "Previous Git hunk")

    map("<leader>ghp", gs.preview_hunk, "Preview hunk")
    map("<leader>ghd", gs.diffthis, "Diff buffer")
    map("<leader>gtb", gs.toggle_current_line_blame, "Toggle blame")
  end,
})
