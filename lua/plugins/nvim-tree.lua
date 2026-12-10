-- lua/plugins/nvim-tree.lua
local nvim_tree = require("nvim-tree")

nvim_tree.setup({
  -- Netrw
  disable_netrw = true,
  hijack_netrw = true,
  hijack_cursor = true,
  hijack_unnamed_buffer_when_opening = false,
  -- Project root
  sync_root_with_cwd = true,
  respect_buf_cwd = false,
  update_focused_file = {
    enable = true,
    update_root = false,
  },
  -- File filters
  filters = {
    dotfiles = false,
    git_ignored = false,
    custom = {
      "^\\.git$",
      "^__pycache__$",
      "^_build$",
      "^\\.pytest_cache$",
      "^\\.ruff_cache$",
      "^\\.mypy_cache$",
    },
  },
  -- Window
  view = {
    side = "left",
    width = {
      min = 30,
      max = 45,
      padding = 1,
    },
    preserve_window_proportions = true,
  },
  -- Git integration
  git = {
    enable = true,
    show_on_dirs = true,
    show_on_open_dirs = true,
    timeout = 400,
  },
  -- LSP diagnostics
  diagnostics = {
    enable = true,
    show_on_dirs = true,
    show_on_open_dirs = false,
    debounce_delay = 100,
    severity = {
      min = vim.diagnostic.severity.HINT,
      max = vim.diagnostic.severity.ERROR,
    },
    icons = {
      hint = "󰌵",
      info = "",
      warning = "",
      error = "",
    },
  },
  -- Filesystem
  filesystem_watchers = {
    enable = true,
    debounce_delay = 50,
  },
  -- File actions
  actions = {
    open_file = {
      quit_on_open = false,
      resize_window = true,
      window_picker = {
        enable = true,
      },
    },
  },
  -- Visual configuration
  renderer = {
    root_folder_label = false,
    highlight_git = "name",
    highlight_opened_files = "none",
    highlight_diagnostics = "none",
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
        file = true,
        folder = true,
        folder_arrow = false,
        git = true,
        diagnostics = true,
      },
      glyphs = {
        default = "",
        symlink = "",
        folder = {
          arrow_closed = "",
          arrow_open = "",
          default = "",
          open = "",
          empty = "",
          empty_open = "",
          symlink = "",
          symlink_open = "",
        },
        git = {
          unstaged = "",
          staged = "",
          unmerged = "",
          renamed = "➜",
          untracked = "",
          deleted = "",
          ignored = "◌",
        },
      },
    },
  },
})

-- Transparent background
local function set_transparency()
  local groups = {
    "NvimTreeNormal",
    "NvimTreeNormalNC",
    "NvimTreeEndOfBuffer",
    "NvimTreeWinSeparator",
    "NvimTreeSignColumn",
  }

  for _, name in ipairs(groups) do
    local hl = vim.api.nvim_get_hl(0, {
      name = name,
      link = false,
    })

    hl.bg = nil
    hl.ctermbg = nil

    vim.api.nvim_set_hl(0, name, hl)
  end
end

vim.api.nvim_create_autocmd("ColorScheme", {
  group = vim.api.nvim_create_augroup(
    "NvimTreeTransparent",
    { clear = true }
  ),
  callback = set_transparency,
})

set_transparency()
