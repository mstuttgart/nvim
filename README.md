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

Wekcome to my [Neovim](https://neovim.io/) configuration. 

A modular, native-first configuration targeting Neovim 0.12.4 on Linux. Prefer built-in commands and explicit configuration over wrappers and automatic workflows.

## Requirements

Neovim 0.12.4, Git, curl, tar, unzip, a C compiler, a compatible recent tree-sitter CLI (0.27.2 was detected previously), Node.js/npm, Python/pip with venv, ripgrep, fd or fdfind, and a Nerd Font. For Rust use rustup. For system clipboard use xclip or a suitable alternative.

```sh
sudo apt install git curl wget unzip tar gzip build-essential ripgrep fd-find xclip python3-venv
rustup component add rust-analyzer rustfmt clippy
```

Install Neovim, Node.js and tree-sitter separately if your distribution versions are too old. Ensure their executables are on PATH.

## Installation

Clone into an unused configuration directory, or copy this configuration into an existing repository after backing it up.

```sh
git clone -b nvim-0.12 https://github.com/mstuttgart/nvim ~/.config/nvim
nvim
```

The remote branch must contain this revision. On first launch, vim.pack installs the locked plugins. Run `:MasonInstallAll` and `:TSInstallAll` and wait for installation to finish. Restart and run `:checkhealth`.

## Plugins (12)

- [conform.nvim](https://github.com/stevearc/conform.nvim)
- [everforest-nvim](https://github.com/neanias/everforest-nvim)
- [gitsigns.nvim](https://github.com/lewis6991/gitsigns.nvim)
- [lualine.nvim](https://github.com/nvim-lualine/lualine.nvim)
- [mason.nvim](https://github.com/mason-org/mason.nvim)
- [mini.indentscope](https://github.com/nvim-mini/mini.indentscope)
- [neogen](https://github.com/danymat/neogen)
- [nvim-autopairs](https://github.com/windwp/nvim-autopairs)
- [nvim-lspconfig](https://github.com/neovim/nvim-lspconfig)
- [nvim-tree.lua](https://github.com/nvim-tree/nvim-tree.lua)
- [nvim-treesitter](https://github.com/nvim-treesitter/nvim-treesitter)
- [nvim-web-devicons](https://github.com/nvim-tree/nvim-web-devicons)
- [plenary.nvim](https://github.com/nvim-lua/plenary.nvim)
- [telescope.nvim](https://github.com/nvim-telescope/telescope.nvim)
- [which-key.nvim](https://github.com/folke/which-key.nvim)

## Language support

| Language | LSP | Manual formatter |
|---|---|---|
| C / C++ | clangd (clang-tidy) | clang-format |
| Bash | bashls (ShellCheck) | LSP fallback if supported |
| Rust | rust-analyzer (Clippy) | rustfmt |
| Python | Basedpyright + Ruff | Ruff |
| HTML / CSS | html / cssls | Prettier |
| XML | LemMinX | LSP fallback if supported |
| TOML | Taplo | Taplo |
| YAML | yamlls | Prettier |
| Lua | lua_ls | StyLua |
| JSON / JSONC / Markdown | No configured LSP | Prettier |

Mason installs the external tools listed in `lua/plugins/mason.lua`. Rust tools are managed by rustup. Diagnostics come from LSP; no independent lint plugin. Lua LS settings target Neovim Lua. Formatting is manual only, with LSP fallback.

## Native completion

LSP completion is enabled on attachment, with automatic triggering on server trigger characters. Use `Ctrl-x Ctrl-o` for manual omnifunc completion, `Ctrl-n` / `Ctrl-p` for word completion or popup navigation, `Ctrl-x Ctrl-f` for paths, `Ctrl-y` to accept and `Ctrl-e` to cancel. Native LSP snippets are supported; use `vim.snippet.jump()` for placeholder navigation if needed. This is not a unified multi-source completion menu. Signature help: `Space l s`.

## Keymaps

Leader is Space. Native LSP: `K`, `grn`, `gra`, `grr`, `gri`, `grt`, `gO`. Diagnostics: `[d`, `]d`. Visual `P` pastes without replacing the unnamed register.

| Key | Action |
|---|---|
| Tab / Shift-Tab | Next / previous buffer |
| Ctrl-s | Save and return to normal mode |
| Visual < / > | Indent and keep selection |
| gd / gD | Definition / declaration |
| Space l s / l d | Signature / diagnostic float |
| Space d l / d q | Location list / quickfix diagnostics |
| Space t d | Toggle diagnostics |
| Space c f | Manual formatting |
| Space c d | Generate documentation |
| Space e t / e e | Toggle explorer / reveal file |
| [h / ]h | Previous / next Git hunk |
| Space g h p / g h d | Preview hunk / diff |
| Space g t b | Toggle blame |
| Space s p / s b / s s / s d | Pickers / buffers / symbols / diagnostics |
| Space s f / s w / s g / s r | Files / word / grep / resume |
| Space s h / s m | Help / manuals |

## Maintenance

- `:lua vim.pack.update()` — update plugins; review and commit the lockfile.
- `:lua vim.print(vim.pack.get())` — inspect managed plugins.
- `:Mason`, `:MasonLog`, `:MasonInstallAll` — tools.
- `:TSInstallAll`, `:TSUpdate`, `:TSStatus` — parsers (if provided by installed revision).
- `:LspInfo`, `:ConformInfo`, `:checkhealth`, `:messages` — troubleshooting.
- `:WhichKey`, `:verbose map`, `:verbose set` — discover mappings and options.

## Structure

`init.lua` sets leaders and disables unused providers and Netrw. `lua/config/` contains options, keymaps and yank highlighting. `lua/plugins/init.lua` declares and loads plugins explicitly; each remaining plugin module configures its own responsibility. `nvim-pack-lock.json` pins plugin revisions. `stylua.toml` defines Lua formatting.

Build, debugging and Git operations are primarily handled in the terminal. Swap files remain disabled; persistent undo is not crash recovery. Native notifications replace floating notification history.

## License

Apache-2.0. See [LICENSE](LICENSE).