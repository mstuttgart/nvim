require("nvim-tree").setup({
  sync_root_with_cwd = true,
  update_focused_file = {
    enable = true,
  },
  filters = {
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
    highlight_git = "name",
    indent_markers = {
      enable = true,
    },
    icons = {
      webdev_colors = false,
      show = {
        folder_arrow = false,
      },
    },
  },
})
