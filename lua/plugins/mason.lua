require("mason").setup({
  PATH = "prepend",
  max_concurrent_installers = 4,
  ui = {
    border = "rounded",
    icons = {
      package_installed = "✓",
      package_pending = "➜",
      package_uninstalled = "✗",
    },
  },
})

local registry = require("mason-registry")

local packages = {
  -- C / C++
  "clangd",
  "clang-format",
  "cppcheck",

  -- Bash
  "bash-language-server",
  "shellcheck",

  -- HTML / CSS
  "html-lsp",
  "css-lsp",
  "prettier",

  -- Python
  "basedpyright",
  "ruff",

  -- XML
  "lemminx",

  -- TOML
  "taplo",

  -- YAML
  "yaml-language-server",
  "yamllint",

  -- Lua
  "lua-language-server",
  "stylua",
}

local function notify(message, level)
  vim.schedule(function()
    vim.notify(message, level, {
      title = "Mason",
    })
  end)
end

registry:on("package:install:success", function(pkg)
  notify(
    pkg.name .. " installed successfully",
    vim.log.levels.INFO
  )
end)

registry:on("package:install:failed", function(pkg)
  notify(
    "Failed to install " .. pkg.name,
    vim.log.levels.ERROR
  )
end)

vim.api.nvim_create_user_command("MasonInstallAll", function()
  registry.refresh(function()
    vim.schedule(function()
      local missing = {}
      local installing = {}
      local unavailable = {}

      for _, name in ipairs(packages) do
        if registry.has_package(name) then
          local pkg = registry.get_package(name)

          if pkg:is_installing() then
            table.insert(installing, name)
          elseif not pkg:is_installed() then
            table.insert(missing, name)
          end
        else
          table.insert(unavailable, name)
        end
      end

      if #unavailable > 0 then
        notify(
          "Unavailable: " .. table.concat(unavailable, ", "),
          vim.log.levels.WARN
        )
      end

      if #installing > 0 then
        notify(
          "Installing: " .. table.concat(installing, ", "),
          vim.log.levels.INFO
        )
      end

      if #missing > 0 then
        vim.cmd("MasonInstall " .. table.concat(missing, " "))
      elseif #installing == 0 and #unavailable == 0 then
        notify(
          "All packages are installed",
          vim.log.levels.INFO
        )
      end
    end)
  end)
end, {
  desc = "Install configured development tools",
})
