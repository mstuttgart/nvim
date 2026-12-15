require("nvim-tree").setup({
  sync_root_with_cwd = true,
  update_focused_file = {
    enable = true,
  },
  filters = {
    git_ignored = false,
    dotfiles = false,
    custom = {
      "^\\.git$",
      "^__pycache__$",
      "^_build$",
      "^\\.pytest_cache$",
      "^\\.ruff_cache$",
      "^\\.mypy_cache$",
    },
  },
  view = {
    width = {
      min = 30,
      max = 45,
    },
  },
  diagnostics = {
    enable = true,
    show_on_dirs = true,
  },
  renderer = {
    root_folder_label = false,
    symlink_destination = false,
    highlight_git = false,
    indent_markers = {
      enable = true,
      icons = {
        corner = "└ ",
        edge = "┆ ",
        item = "┆ ",
        none = "  ",
      },
    },
    icons = {
      webdev_colors = false,
      show = {
        folder_arrow = false,
      },
      glyphs = {
        git = {
          unstaged = "~",
          staged = "✓",
          unmerged = "!",
          renamed = "→",
          untracked = "+",
          deleted = "−",
          ignored = "◌",
        },
      },
    },
  },
})

local set = vim.keymap.set

-- File explorer
set("n", "<leader>et", "<cmd>NvimTreeToggle<cr>", {
  desc = "Toggle explorer",
})

set("n", "<leader>ee", "<cmd>NvimTreeFindFile<cr>", {
  desc = "Reveal current file",
})
