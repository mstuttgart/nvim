require("blink.cmp").setup({
  keymap = {
    preset = "default",
  },
  appearance = {
    nerd_font_variant = "mono",
  },
  snippets = {
    preset = "default",
  },
  sources = {
    default = {
      "lsp",
      "path",
      "snippets",
      "buffer",
    },
  },
  completion = {
    documentation = {
      auto_show = true,
      auto_show_delay_ms = 300,
      window = {
        border = "rounded",
      },
    },
    menu = {
      border = "rounded",
    },
    ghost_text = {
      enabled = false,
    },
  },
  signature = {
    enabled = true,
    window = {
      border = "rounded",
    },
  },
  fuzzy = {
    implementation = "lua",
  },
})
