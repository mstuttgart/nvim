local notify = require("notify")

notify.setup({
  stages = "fade_in_slide_out",
  timeout = 3000,
  fps = 30,
  render = "compact",
  top_down = true,
  background_colour = "#2d353b",
  minimum_width = 30,
  max_width = 60,
  max_height = 10,
  level = vim.log.levels.INFO,
})

vim.notify = notify
