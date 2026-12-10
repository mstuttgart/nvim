local cli_path =
  vim.fn.expand("~/.local/opt/tree-sitter/bin")

vim.env.PATH = cli_path .. ":" .. vim.env.PATH

local ts = require("nvim-treesitter")

ts.setup({
  install_dir = vim.fn.stdpath("data") .. "/site",
})

local parsers = {
  -- Linguagens
  "c",
  "cpp",
  "html",
  "css",
  "rust",
  "python",
  "xml",
  "toml",
  "yaml",
  "lua",

  -- Complementares
  "bash",
  "json",
  "markdown",
  "markdown_inline",
  "vim",
  "vimdoc",
  "query",
}

vim.api.nvim_create_user_command("TSInstallAll", function()
  ts.install(parsers, {
    summary = true,
  })
end, {
  desc = "Install configured Treesitter parsers",
})

local group = vim.api.nvim_create_augroup(
  "UserTreesitter",
  { clear = true }
)

vim.api.nvim_create_autocmd("FileType", {
  group = group,
  pattern = {
    "c",
    "cpp",
    "html",
    "css",
    "rust",
    "python",
    "xml",
    "toml",
    "yaml",
    "lua",
    "sh",
    "json",
    "markdown",
    "vim",
    "help",
    "query",
  },
  callback = function(args)
    local ok = pcall(vim.treesitter.start, args.buf)

    if not ok then
      return
    end

    local lang = vim.treesitter.language.get_lang(
      vim.bo[args.buf].filetype
    )

    if lang and vim.treesitter.query.get(lang, "indents") then
      vim.bo[args.buf].indentexpr =
        "v:lua.require'nvim-treesitter'.indentexpr()"
    end
  end,
})
