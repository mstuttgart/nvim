
local opt = vim.opt

-- Line numbers
opt.number = true
opt.relativenumber = false

-- Indentation
opt.tabstop = 2
opt.shiftwidth = 2
opt.expandtab = true

-- Search
opt.ignorecase = true
opt.smartcase = true

-- Appearance
opt.wrap = false
opt.cursorline = true
opt.termguicolors = true
opt.showmode = false
opt.signcolumn = "yes"

-- Clipboard
opt.clipboard = "unnamedplus"

-- Windows
opt.splitright = true
opt.splitbelow = true

-- Files
opt.backup = false
opt.writebackup = false
opt.swapfile = false
opt.undofile = true
opt.autoread = true

-- Keymaps
opt.timeoutlen = 500
