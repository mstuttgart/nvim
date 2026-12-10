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
  <a href="#features">Features</a> |
  <a href="#requirements">Requirements</a> |
  <a href="#installation">Installation</a> |
  <a href="#language-support">Languages</a> |
  <a href="#plugins">Plugins</a> |
  <a href="#keymaps">Keymaps</a> |
  <a href="#credits">Credits</a>
</p>

## About

Wekcome to my [Neovim](https://neovim.io/) configuration. A minimal, modular Neovim configuration for everyday development, built around native Neovim APIs and `vim.pack`. 

Tested with Neovim 0.12.4 on Linux.

## Features

- Native plugin management and LSP configuration (`vim.pack`, `vim.lsp`).
- Everforest theme, Lualine statusline and floating notifications.
- Telescope search, Nvim-tree file explorer and Which-key hints.
- Treesitter highlighting and indentation where queries are available.
- Blink.cmp completion with native snippets and Lua fuzzy matching.
- Formatting on save, complementary linting and Git signs.
- Build, debugging, Git workflows and sessions are handled externally or with native commands as needed.

## Requirements

- Neovim 0.12.4 (tested), Git, curl, tar, unzip and standard build tools including a C compiler.
- A recent `tree-sitter` CLI compatible with nvim-treesitter (0.27.2 detected in the tested environment).
- Node.js/npm and Python/pip with venv support for Mason packages.
- Rustup/Cargo for Rust development.
- ripgrep and fd (or fdfind) for Telescope.
- Nerd Font recommended for icons; xclip or another supported clipboard tool for system clipboard integration.

On Debian/Ubuntu-based systems, common dependencies can be installed with:

```sh
sudo apt install git curl wget unzip tar gzip build-essential ripgrep fd-find xclip python3-venv
```

Install a compatible Neovim, Node.js and Rust toolchain separately if required. If the system Tree-sitter CLI is too old, install a recent version with Cargo:

```sh
cargo install tree-sitter-cli --locked
```

Ensure the Cargo bin directory is on PATH. The configuration also prepends `~/.local/opt/tree-sitter/bin` to PATH for an optional isolated CLI installation.

## Installation

Review the configuration before installing. Back up an existing configuration first:

```sh
mv ~/.config/nvim ~/.config/nvim-backup
```

Run the backup command only if the source exists and the destination does not. Do not delete Neovim data, state or cache directories indiscriminately.

```sh
git clone https://github.com/mstuttgart/nvim ~/.config/nvim
nvim
```

After plugins are loaded, run these commands inside Neovim:

```vim
:MasonInstallAll
:TSInstallAll
```

Wait for installations to finish, then check `:Mason`, `:TSStatus` and `:checkhealth`. Restart Neovim if necessary. External tools and parsers are not automatically installed just by cloning the repository.

For Rust, install the components for your active Rustup toolchain:

```sh
rustup component add rust-analyzer rustfmt clippy
```

Optional complementary linters (`cppcheck`, `htmlhint`, `luacheck`, `shellcheck`) must be installed separately and available on PATH. The lint module skips unavailable executables.

## Language support

| Language | LSP | Formatter | Additional lint |
|---|---|---|---|
| C / C++ | clangd | clang-format | cppcheck |
| HTML | html | Prettier | HTMLHint |
| CSS | cssls | Prettier | LSP diagnostics |
| Rust | rust-analyzer | rustfmt | Clippy via LSP |
| Python | Basedpyright, Ruff | Ruff | Ruff |
| XML | LemMinX | LSP fallback (manual) | LSP diagnostics |
| TOML | Taplo | Taplo | LSP diagnostics |
| YAML | yamlls | Prettier | yamllint |
| Lua | lua_ls | StyLua | Luacheck |
| Bash | — | — | ShellCheck |
| JSON / JSONC / Markdown | — | Prettier | — |

The table describes configured support, not a guarantee that every external executable is installed. XML is not mapped for format-on-save. Lua LS settings are currently oriented toward Neovim configuration development.

## Plugins (15)

- [blink.cmp](https://github.com/saghen/blink.cmp)
- [conform.nvim](https://github.com/stevearc/conform.nvim)
- [everforest-nvim](https://github.com/neanias/everforest-nvim)
- [gitsigns.nvim](https://github.com/lewis6991/gitsigns.nvim)
- [lualine.nvim](https://github.com/nvim-lualine/lualine.nvim)
- [mason.nvim](https://github.com/mason-org/mason.nvim)
- [nvim-lint](https://github.com/mfussenegger/nvim-lint)
- [nvim-lspconfig](https://github.com/neovim/nvim-lspconfig)
- [nvim-notify](https://github.com/rcarriga/nvim-notify)
- [nvim-tree.lua](https://github.com/nvim-tree/nvim-tree.lua)
- [nvim-treesitter](https://github.com/nvim-treesitter/nvim-treesitter)
- [nvim-web-devicons](https://github.com/nvim-tree/nvim-web-devicons)
- [plenary.nvim](https://github.com/nvim-lua/plenary.nvim)
- [telescope.nvim](https://github.com/nvim-telescope/telescope.nvim)
- [which-key.nvim](https://github.com/folke/which-key.nvim)

## Keymaps

Leader and local leader: **Space**. LSP and Git mappings are buffer-local where applicable.

| Key | Action |
|---|---|
| Tab / Shift-Tab | Next / previous buffer |
| Ctrl-S | Save |
| Space s f / s g | Find files / live grep |
| Space s b / s s | Buffers / document symbols |
| Space s d / s w | Diagnostics / search current word |
| Space s p / s r | Built-in pickers / resume |
| Space s h / s m | Help tags / manual pages |
| Space e t / e f | Toggle / focus explorer |
| Space e e / e r / e c | Reveal file / refresh / collapse |
| gd / gD / gi / K | Definition / declaration / implementation / hover |
| Space l r / l a / l s | Rename / code action / signature help |
| Space l f / l t / l d / l i | References / type definition / line diagnostics / LSP info |
| Space c f / c l / c i | Format / lint / formatter info |
| Space d l / d q | Location list / quickfix diagnostics |
| Space t f / t d | Toggle autoformat / diagnostics |
| ]h / [h | Next / previous Git hunk |
| Space g h s / g h r | Stage / reset hunk |
| Space g h p / g h i / g h d | Preview / inline preview / diff |
| Space g b s / g b r / g b l | Stage buffer / reset buffer / blame |
| Space g t b / g t d / g t w | Toggle blame / deleted lines / word diff |
| Space n n / n l / n d | Notification history / list / dismiss |
| Space p a / p m / p l | Install tools / Mason / Mason log |
| Space p i / p s / p u | Install parsers / parser status / update parsers |
| Space p p / p v | Update plugins / plugin status |
| Space p h / p n | Health check / Neovim messages |
| Space ? | Buffer-local keymaps |

## Maintenance

- `:PackStatus`, `:PackList`, `:PackUpdate`: inspect and update plugins.
- `:MasonInstallAll`, `:Mason`, `:MasonLog`: manage configured development tools.
- `:TSInstallAll`, `:TSStatus`, `:TSUpdate`: manage parsers.
- `:ConformInfo`: inspect formatter availability.
- `:FormatDisable` / `:FormatDisable!`: disable automatic formatting globally / for the current buffer.
- `:FormatEnable`: re-enable automatic formatting globally and for the current buffer.
- `:checkhealth`, `:checkhealth vim.lsp`: diagnose the environment.

Keep `nvim-pack-lock.json` under version control. Review changes after plugin updates.

## Structure

```text
nvim/
├── init.lua
├── nvim-pack-lock.json
├── stylua.toml
└── lua/
    ├── config/
    │   ├── init.lua
    │   ├── options.lua
    │   ├── keymaps.lua
    │   └── autocmds.lua
    └── plugins/
        ├── init.lua
        ├── colorscheme.lua
        ├── completion.lua
        ├── conform.lua
        ├── git.lua
        ├── lint.lua
        ├── lsp.lua
        ├── lualine.lua
        ├── mason.lua
        ├── notify.lua
        ├── nvim-tree.lua
        ├── telescope.lua
        ├── treesitter.lua
        └── which-key.lua
```

## License

[Apache License 2.0](LICENSE).

Copyright (C) 2023-2024 by Michell Stuttgart.