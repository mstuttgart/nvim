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

lualine.setup({
  options = {
    theme = "everforest",
    icons_enabled = true,
    component_separators = {
      left = "│",
      right = "│",
    },
    section_separators = {
      left = "",
      right = "",
    },
    globalstatus = true,
    always_divide_middle = true,
    disabled_filetypes = {
      statusline = {
        "alpha",
        "dashboard",
      },
      winbar = {},
    },
    refresh = {
      statusline = 100,
      tabline = 100,
      winbar = 100,
    },
  },
  sections = {
    lualine_a = {
      "mode",
    },
    lualine_b = {
      "branch",
      {
        "diff",
        symbols = {
          added = "+",
          modified = "~",
          removed = "-",
        },
      },
    },
    lualine_c = {
      {
        "diagnostics",
        sources = { "nvim_diagnostic" },
        symbols = {
          error = " ",
          warn = " ",
          info = " ",
          hint = "󰌵 ",
        },
        colored = true,
        update_in_insert = false,
        always_visible = false,
      },
      {
        "filename",
        path = 1,
        symbols = {
          modified = "●",
          readonly = "",
          unnamed = "[No Name]",
          newfile = "[New]",
        },
      },
    },
    lualine_x = {
      lsp_status,
      "encoding",
      "fileformat",
      "filetype",
    },
    lualine_y = {
      "progress",
    },
    lualine_z = {
      "location",
    },
  },
  inactive_sections = {
    lualine_a = {},
    lualine_b = {},
    lualine_c = { "filename" },
    lualine_x = { "location" },
    lualine_y = {},
    lualine_z = {},
  },
  tabline = {},
  winbar = {},
  inactive_winbar = {},
  extensions = {
    "nvim-tree",
    "quickfix",
    "mason",
  },
})
