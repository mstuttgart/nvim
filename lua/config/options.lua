local opt = vim.opt

-- Appearance
opt.number = true
opt.wrap = false
opt.cursorline = true
opt.showmode = false
opt.signcolumn = "yes"

-- Indentation
opt.tabstop = 2
opt.shiftwidth = 2
opt.expandtab = true

-- Search
opt.ignorecase = true
opt.smartcase = true

-- Clipboard
opt.clipboard = "unnamedplus"

-- Windows
opt.splitright = true
opt.splitbelow = true

-- Files
opt.undofile = true
opt.swapfile = false

-- Keymaps
opt.timeoutlen = 500

-- Completion options
opt.completeopt = "menuone,noselect,popup"
