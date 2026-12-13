require("bufferline").setup({
  options = {
    mode = "buffers",
    diagnostics = false,
    modified_icon = "●",
    show_buffer_close_icons = false,
    show_close_icon = false,
    always_show_bufferline = false,
    separator_style = "thin",
    offsets = {
      {
        filetype = "NvimTree",
        text = "Explorer",
        text_align = "left",
        separator = true,
      },
    },
  },
})
