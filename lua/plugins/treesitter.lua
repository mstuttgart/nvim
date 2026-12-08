local plugin = {
  "nvim-treesitter/nvim-treesitter",
  branch = "master",
  version = false,
  build = ":TSUpdate",
  event = { "BufReadPre", "BufNewFile" },
  init = function()
    vim.filetype.add {
      extension = { rasi = "rasi", rofi = "rasi", wofi = "rasi" },
      filename = { ["vifmrc"] = "vim" },
      pattern = {
        [".*/waybar/config"] = "jsonc",
        [".*/mako/config"] = "dosini",
        [".*/kitty/.+%.conf"] = "bash",
        [".*/.tmux.conf"] = "bash",
        [".*/hypr/.+%.conf"] = "hyprlang",
        ["%.env%.[%w_.-]+"] = "sh",
      },
    }
  end,
  config = function()
    require("nvim-treesitter.configs").setup {
      ensure_installed = {
        "git_config",
        "gitignore",
        "json",
        "cpp",
        "c",
        "rust",
        "ssh_config",
        "xml",
        "bash",
        "lua",
        "meson",
        "ninja",
        "python",
        "query",
        "regex",
        "ron",
      },
      auto_install = true,
      highlight = { enable = true },
      indent = { enable = true, disable = { "python" } },
    }
  end,
}

return plugin
