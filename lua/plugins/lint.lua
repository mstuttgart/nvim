local lint = require("lint")

lint.linters_by_ft = {
  yaml = { "yamllint" },
  c = { "cppcheck" },
  cpp = { "cppcheck" },
  html = { "htmlhint" },
  lua = { "luacheck" },
  sh = { "shellcheck" },
}

local function run_lint()
  if vim.bo.buftype ~= "" or not vim.bo.modifiable then
    return
  end

  local linters = lint.linters_by_ft[vim.bo.filetype]

  if not linters then
    return
  end

  local available = {}

  for _, name in ipairs(linters) do
    local linter = lint.linters[name]

    if linter then
      local cmd = linter.cmd

      if type(cmd) == "function" then
        cmd = cmd()
      end

      if type(cmd) == "string"
        and vim.fn.executable(cmd) == 1 then
        table.insert(available, name)
      end
    end
  end

  if #available > 0 then
    lint.try_lint(available)
  end
end

vim.api.nvim_create_autocmd({
  "BufEnter",
  "BufWritePost",
}, {
  group = vim.api.nvim_create_augroup(
    "UserLint",
    { clear = true }
  ),
  callback = run_lint,
})

vim.keymap.set("n", "<leader>cl", run_lint, {
  desc = "Run linter",
})
