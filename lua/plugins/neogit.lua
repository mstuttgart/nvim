local neogit = require("neogit")

neogit.setup({
  kind = "tab",
  disable_hint = false,
  disable_context_highlighting = false,
  disable_signs = false,
  graph_style = "unicode",
  remember_settings = true,
  auto_refresh = true,
  integrations = {
    telescope = true,
    diffview = true,
  },
  commit_editor = {
    kind = "tab",
  },
  commit_select_view = {
    kind = "tab",
  },
  commit_view = {
    kind = "vsplit",
  },
  log_view = {
    kind = "tab",
  },
  reflog_view = {
    kind = "tab",
  },
  signs = {
    hunk = { "", "" },
    item = { "▸", "▾" },
    section = { "▸", "▾" },
  },
})
