-- import modules
vim.g.mapleader = " "
vim.g.maplocalleader = " "

require "core.options"
require "core.keymaps"
require "core.autocommands"
require "core.lazy"

vim.cmd "colorscheme gruvbox"
