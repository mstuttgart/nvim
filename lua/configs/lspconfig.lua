require("nvchad.configs.lspconfig").defaults()

local servers = { 
    "html", 
    "clangd",
    "mesonlsp",
    "pyright",
    "bashls",
    "lua_ls",
    "lemminx",
    "rust_analyzer",
    "taplo",
}

vim.lsp.config("clangd", {
    cmd = {
    "clangd",
    "--background-index",
    "--clang-tidy",
    "--header-insertion=iwyu",
    "--completion-style=detailed",
    },
})

vim.lsp.enable(servers)

-- read :h vim.lsp.config for changing options of lsp servers 
