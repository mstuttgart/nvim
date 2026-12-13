require("blink.cmp").setup({
  completion = {
    documentation = {
      auto_show = true,
    },
  },
  signature = {
    enabled = true,
  },
  fuzzy = {
    implementation = "lua",
  },
})
