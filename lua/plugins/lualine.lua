local lualine = require("lualine")

-- show LSP status in the statusline
local function lsp_status()
  local clients = vim.lsp.get_clients({
    bufnr = 0,
  })

  if #clients == 0 then
    return ""
  end

  local names = {}

  for _, client in ipairs(clients) do
    table.insert(names, client.name)
  end

  table.sort(names)

  return " " .. table.concat(names, ", ")
end

require("lualine").setup({
  options = {
    theme = "everforest",
    globalstatus = true,
    component_separators = {
      left = "│",
      right = "│",
    },
    section_separators = {
      left = "",
      right = "",
    },
  },
  sections = {
    lualine_a = { "mode" },
    lualine_b = { "branch", "diff" },
    lualine_c = {
      "diagnostics",
      { "filename", path = 1 },
    },
    lualine_x = {
      lsp_status,
      "encoding",
      "fileformat",
      "filetype",
    },
    lualine_y = { "progress" },
    lualine_z = { "location" },
  },
  extensions = {
    "nvim-tree",
    "quickfix",
    "mason",
  },
})
