local gitsigns = require("gitsigns")

gitsigns.setup({
  signs = {
    add = { text = "│" },
    change = { text = "│" },
    delete = { text = "_" },
    topdelete = { text = "‾" },
    changedelete = { text = "~" },
    untracked = { text = "┆" },
  },
  signcolumn = true,
  numhl = false,
  linehl = false,
  word_diff = false,
  current_line_blame = true,
  current_line_blame_opts = {
    virt_text = true,
    virt_text_pos = "right_align",
    delay = 1000,
    ignore_whitespace = false,
    virt_text_priority = 100,
    use_focus = true,
  },
  current_line_blame_formatter = "<author>, <author_time:%R> - <summary>",
  preview_config = {
    border = "rounded",
  },
  on_attach = function(bufnr)
    local function map(mode, lhs, rhs, desc)
      vim.keymap.set(mode, lhs, rhs, {
        buffer = bufnr,
        silent = true,
        desc = desc,
      })
    end

    -- Navigation
    map("n", "]h", function()
      gitsigns.nav_hunk("next")
    end, "Next Git hunk")

    map("n", "[h", function()
      gitsigns.nav_hunk("prev")
    end, "Previous Git hunk")

    -- Hunk actions
    map(
      "n",
      "<leader>ghs",
      gitsigns.stage_hunk,
      "Stage hunk"
    )

    map(
      "n",
      "<leader>ghr",
      gitsigns.reset_hunk,
      "Reset hunk"
    )

    map("v", "<leader>ghs", function()
      gitsigns.stage_hunk({
        vim.fn.line("."),
        vim.fn.line("v"),
      })
    end, "Stage selected hunk")

    map("v", "<leader>ghr", function()
      gitsigns.reset_hunk({
        vim.fn.line("."),
        vim.fn.line("v"),
      })
    end, "Reset selected hunk")

    map(
      "n",
      "<leader>ghp",
      gitsigns.preview_hunk,
      "Preview hunk"
    )

    map(
      "n",
      "<leader>ghi",
      gitsigns.preview_hunk_inline,
      "Preview hunk inline"
    )

    -- Buffer actions
    map(
      "n",
      "<leader>gbs",
      gitsigns.stage_buffer,
      "Stage buffer"
    )

    map(
      "n",
      "<leader>gbr",
      gitsigns.reset_buffer,
      "Reset buffer"
    )

    -- Blame
    map("n", "<leader>gbl", function()
      gitsigns.blame_line({ full = true })
    end, "Blame current line")

    -- Diff
    map(
      "n",
      "<leader>ghd",
      gitsigns.diffthis,
      "Diff current buffer"
    )

    -- Toggles
    map(
      "n",
      "<leader>gtb",
      gitsigns.toggle_current_line_blame,
      "Toggle line blame"
    )

    map(
      "n",
      "<leader>gtd",
      gitsigns.toggle_deleted,
      "Toggle deleted lines"
    )

    map(
      "n",
      "<leader>gtw",
      gitsigns.toggle_word_diff,
      "Toggle word diff"
    )
  end,
})
