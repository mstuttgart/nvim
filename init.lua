-- Entry point for Neovim configuration
-- init.lua

-- Leader keys
vim.g.mapleader = " "
vim.g.maplocalleader = " "

-- Disable Netrw
vim.g.loaded_netrw = 1
vim.g.loaded_netrwPlugin = 1

-- General configuration
require("config")

-- Plugin manager
require("plugins")
