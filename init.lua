-- Entry point for Neovim configuration
-- init.lua

-- Leader keys
vim.g.mapleader = " "
vim.g.maplocalleader = " "

-- General configuration
require("config")

-- Plugin manager
require("plugins")
