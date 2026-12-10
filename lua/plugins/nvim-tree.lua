-- disable netrw at the very start of your init.lua
vim.g.loaded_netrw = 1
vim.g.loaded_netrwPlugin = 1

-- optionally enable 24-bit colour
vim.opt.termguicolors = true

-- Mantém o fundo transparente do NvimTree ao trocar de tema
vim.api.nvim_create_autocmd("ColorScheme", {
  group = vim.api.nvim_create_augroup("NvimTreeTransparent", { clear = true }),
  callback = function()
    vim.api.nvim_set_hl(0, "NvimTreeNormal", { bg = "NONE", ctermbg = "NONE" })
    vim.api.nvim_set_hl(0, "NvimTreeEndOfBuffer", { bg = "NONE", ctermbg = "NONE" })
  end,
})

local config = {
  filters = {
    dotfiles = false,
    custom = { "^\\.git$", "__pycache__", "^_build$" },
  },
  disable_netrw = true,
  hijack_netrw = true,
  hijack_cursor = true,
  hijack_unnamed_buffer_when_opening = false,
  sync_root_with_cwd = true,
  update_focused_file = {
    enable = true,
    update_root = false,
  },
  view = {
    adaptive_size = true,
    side = "left",
    width = 30,
    preserve_window_proportions = true,
  },
  git = {
    enable = true,
    ignore = false,
    show_on_dirs = true,
    show_on_open_dirs = true,
    timeout = 400,
  },
  filesystem_watchers = {
    enable = true,
  },
  actions = {
    open_file = {
      resize_window = true,
    },
  },
  renderer = {
    root_folder_label = false,
    highlight_git = false,
    highlight_opened_files = "none",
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
        git = false,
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
}

-- Custom on_attach function for nvim-tree
local function my_on_attach(bufnr)

  local api = require("nvim-tree.api")

  local function opts(desc)
    return { desc = "nvim-tree: " .. desc, buffer = bufnr, noremap = true, silent = true, nowait = true }
  end

  -- default mappings
  api.map.on_attach.default(bufnr)

  -- custom mappings
  local set = vim.keymap.set

  -- { "<leader>ef", "<cmd>NvimTreeFocus<CR>", desc = "Focus NvimTree" },
  --     { "<leader>et", "<cmd>NvimTreeToggle<CR>", desc = "Toggle NvimTree" },
  --     { "<leader>ee", "<cmd>NvimTreeFindFile<CR>", desc = "NvimTree open with current File" },
  --     { "<leader>er", "<cmd>NvimTreeRefresh<CR>", desc = "NvimTree Refresh" },
  --     { "<leader>ec", "<cmd>NvimTreeCollapse<CR>", desc = "Collapse NvimTree" },
  vim.keymap.set("n", "<leader>ef", "<cmd>NvimTreeFocus<CR>", opts("Focus NvimTree"))
  --   vim.keymap.set("n", "?", api.tree.toggle_help, opts("Help"))
end
-- empty setup using defaults
-- require("nvim-tree").setup(
--   {
--     keys = {
--       { "<leader>ef", "<cmd>NvimTreeFocus<CR>", desc = "Focus NvimTree" },
--       { "<leader>et", "<cmd>NvimTreeToggle<CR>", desc = "Toggle NvimTree" },
--       { "<leader>ee", "<cmd>NvimTreeFindFile<CR>", desc = "NvimTree open with current File" },
--       { "<leader>er", "<cmd>NvimTreeRefresh<CR>", desc = "NvimTree Refresh" },
--       { "<leader>ec", "<cmd>NvimTreeCollapse<CR>", desc = "Collapse NvimTree" },
--     },
--     -- init = function()
--     --   -- Mantém o fundo transparente do NvimTree ao trocar de tema
--     --   vim.api.nvim_create_autocmd("ColorScheme", {
--     --     group = vim.api.nvim_create_augroup("NvimTreeTransparent", { clear = true }),
--     --     callback = function()
--     --       vim.api.nvim_set_hl(0, "NvimTreeNormal", { bg = "NONE", ctermbg = "NONE" })
--     --       vim.api.nvim_set_hl(0, "NvimTreeEndOfBuffer", { bg = "NONE", ctermbg = "NONE" })
--     --     end,
--     --   })
--     -- end,
--   }
-- )
require("nvim-tree").setup(
  config,
  {
    on_attach = my_on_attach,
  }
)
