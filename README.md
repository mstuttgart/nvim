<h2 align="center">
    <br>
  <a href="https://neovim.io">
    <img src="https://github.com/mstuttgart/nvim/assets/8174740/585d3de3-fb9e-43f8-bc43-068aa073b157" width="50%">
  </a>
</h2>

<p align="center">

<a href="https://dotfyle.com/mstuttgart/nvim">
<img src="https://dotfyle.com/mstuttgart/nvim/badges/plugins?style=for-the-badge" />
</a>
<a href="https://dotfyle.com/mstuttgart/nvim">
 <img src="https://dotfyle.com/mstuttgart/nvim/badges/leaderkey?style=for-the-badge" />
</a>
<a href="https://dotfyle.com/mstuttgart/nvim">
 <img src="https://dotfyle.com/mstuttgart/nvim/badges/plugin-manager?style=for-the-badge" />
</a>

</p>

<p align="center">
  <a href="#about">About</a> |
  <a href="#requirements">Requirements</a> |
  <a href="#install">Install</a> |
  <a href="#features">Features</a> |
  <a href="#credits">Credits</a>
</p>

## About

Wekcome to my [Neovim](https://neovim.io/) configuration.

- Blazing fast startup time with [lazy.nvim](https://github.com/folke/lazy.nvim)
- Language Server Protocol with [nvim-lspconfig](https://github.com/neovim/nvim-lspconfig)
- Resolving lsp servers, linters and formatters [mason.nvim](https://github.com/williamboman/mason.nvim)
- Autocompletion with [nvim-cmp](https://github.com/hrsh7th/nvim-cmp)
- Formatting with [conform.nvim](https://github.com/stevearc/conform.nvim)
- Asynchronous linter with [nvim-lint](https://github.com/mfussenegger/nvim-lint)
- Snippets with [LuaSnip](https://github.com/L3MON4D3/LuaSnip)
- Fuzzy find with [telescope.nvim](https://github.com/nvim-telescope/telescope.nvim), [telescope-fzf-native](https://github.com/nvim-telescope/telescope-fzf-native.nvim), and [live-grep-args](https://github.com/nvim-telescope/telescope-live-grep-args.nvim)

The configured language servers are clangd (C/C++), mesonlsp, pyright (Python), bashls, lua_ls, and lemminx (XML). Formatters and linters are separately configured for Bash, C/C++, Lua, Meson, Python, TOML, XML, YAML, and Make.

> [!IMPORTANT]
> The intention of this configuration was never to be a fully customizable "distribution" like NvChad, LazyVim, etc. Use it for your inspiration

![Screenshot from 2024-05-04 14-21-42](https://github.com/mstuttgart/nvim/assets/8174740/51b6059b-cdf9-4478-b5f9-6340f3b847bb)


## Requirements

> [!NOTE]
> Install requires Neovim 0.11+.

> [!CAUTION]
> Always review the code before installing a configuration.

- [Nerd Fonts](https://www.nerdfonts.com/) (v3.0 or greater).
- [Git](https://git-scm.com/) - to install nvim plugins with [lazy.nvim](https://github.com/folke/lazy.nvim).
- [Node](https://nodejs.org/) and [NPM](https://www.npmjs.com/package/npm) - to install language servers and debug adapters with [mason.nvim](https://github.com/williamboman/mason.nvim).
- [Python3](https://www.python.org/) and [PIP](https://pip.pypa.io/en/stable/installation/) - to install formatters and linters.
- [ripgrep (rg)](https://github.com/BurntSushi/ripgrep) - to search patterns with [nvim-telescope](https://github.com/nvim-telescope/telescope.nvim).
- [fd](https://github.com/sharkdp/fd) - to find files with [nvim-telescope](https://github.com/nvim-telescope/telescope.nvim).
- [Cppcheck](https://cppcheck.sourceforge.io/) - required on `PATH` for C/C++ linting; install it with your system package manager (on Debian/Ubuntu: `sudo apt install cppcheck`).
- [lazygit](https://github.com/jesseduffield/lazygit) **_(optional)_**.
- a **C** compiler for [nvim-treesitter](https://github.com/nvim-treesitter/nvim-treesitter#requirements).

## Install

If you have a previous `Neovim` config, make sure to make a backup before installing this 
setup.

```bash
mv ~/.config/nvim ~/.config/nvim.bak
```

Remove old `Neovim` cache setup (if you have a previous `Neovim` config) to a clean install:

```bash
rm -rf ~/.local/share/nvim ~/.local/state/nvim ~/.cache/nvim
```

To install this configuration, you just need to clone this repository:

```bash
git clone https://github.com/mstuttgart/nvim ~/.config/nvim --depth 1
```

Finally, start `Neovim`

```bash
nvim
```

## Features

The main features and plugins provided by this setup are as follows:

<details><summary> <b>Plugins (Click to expand!)</b></summary>

#### Interface

- [bufferline.nvim](https://github.com/akinsho/bufferline.nvim), [dropbar.nvim](https://github.com/Bekaboo/dropbar.nvim), [lualine.nvim](https://github.com/nvim-lualine/lualine.nvim), [nvim-tree.lua](https://github.com/nvim-tree/nvim-tree.lua)
- [catppuccin](https://github.com/catppuccin/nvim), [everforest](https://github.com/neanias/everforest-nvim)
- [dressing.nvim](https://github.com/stevearc/dressing.nvim), [noice.nvim](https://github.com/folke/noice.nvim)

#### Editing

- [nvim-cmp](https://github.com/hrsh7th/nvim-cmp), [LuaSnip](https://github.com/L3MON4D3/LuaSnip), [nvim-autopairs](https://github.com/windwp/nvim-autopairs)
- [ts-comments.nvim](https://github.com/folke/ts-comments.nvim), [mini.cursorword](https://github.com/nvim-mini/mini.cursorword), [mini.indentscope](https://github.com/nvim-mini/mini.indentscope), [neogen](https://github.com/danymat/neogen)

#### Development

- [nvim-lspconfig](https://github.com/neovim/nvim-lspconfig), [mason.nvim](https://github.com/mason-org/mason.nvim), [mason-tool-installer.nvim](https://github.com/WhoIsSethDaniel/mason-tool-installer.nvim)
- [conform.nvim](https://github.com/stevearc/conform.nvim), [nvim-lint](https://github.com/mfussenegger/nvim-lint), [gitsigns.nvim](https://github.com/lewis6991/gitsigns.nvim)
- [telescope.nvim](https://github.com/nvim-telescope/telescope.nvim), [nvim-treesitter](https://github.com/nvim-treesitter/nvim-treesitter), [outline.nvim](https://github.com/hedyhli/outline.nvim)

#### Utilities

- [which-key.nvim](https://github.com/folke/which-key.nvim), [better-escape.nvim](https://github.com/max397574/better-escape.nvim), [neoscroll.nvim](https://github.com/karb94/neoscroll.nvim)
- [plenary.nvim](https://github.com/nvim-lua/plenary.nvim), [mini.bufremove](https://github.com/nvim-mini/mini.bufremove)

</details>

<details><summary> <b>LSP (Click to expand!)</b></summary>

- clangd
- mesonlsp
- pyright
- bashls
- lua_ls
- lemminx

</details>

## Credits

Copyright (C) 2023-2026 by Michell Stuttgart
