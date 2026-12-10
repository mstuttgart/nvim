-- general keybinds

-- Shorten function name
local set = vim.keymap.set
local opts = { noremap = true, silent = true }

-- Tab/Shift-Tab: Like browser tabs, feels natural
set("n", "<Tab>", ":bnext<CR>", { desc = "Next buffer" })
set("n", "<S-Tab>", ":bprevious<CR>", { desc = "Previous buffer" })

-- insert single and double quotes sorround selection
set({ "v" }, '"', 'di""<esc>P', { desc = "Insert double quotes surround word" })
set({ "v" }, "'", "di''<esc>P", { desc = "Insert single quotes surround word" })

-- Better indenting (stay in visual mode)
set("v", "<", "<gv")
set("v", ">", ">gv")

-- Better paste (doesn't replace clipboard with deleted text)
set("v", "p", '"_dP', opts)

-- Save file (works in all modes)
set({ "i", "x", "n", "s" }, "<C-s>", "<cmd>w<cr><esc>", { desc = "Save File" })

-- Package management keymaps
set("n", "<leader>pa", "<cmd>MasonInstallAll<cr>", {
  desc = "Install all development tools",
})

set("n", "<leader>pp", function()
  vim.pack.update()
end, {
  desc = "Update plugins",
})

set(
  "n",
  "<leader>pm",
  "<cmd>Mason<cr>",
  { desc = "Mason" }
)

set(
  "n",
  "<leader>pl",
  "<cmd>MasonLog<cr>",
  { desc = "Mason log" }
)

set(
  "n",
  "<leader>ps",
  "<cmd>TSStatus<cr>",
  { desc = "Treesitter status" }
)

set(
  "n",
  "<leader>pi",
  "<cmd>TSInstallAll<cr>",
  { desc = "Install parsers" }
)

set(
  "n",
  "<leader>pu",
  "<cmd>TSUpdate<cr>",
  { desc = "Update parsers" }
)

set(
  "n",
  "<leader>ph",
  "<cmd>checkhealth<cr>",
  { desc = "Check health" }
)

set(
  "n",
  "<leader>pn",
  "<cmd>messages<cr>",
  { desc = "Notification history" }
)

set("n", "<leader>pp", "<cmd>PackUpdate<cr>", {
  desc = "Update plugins",
})

set("n", "<leader>pv", "<cmd>PackStatus<cr>", {
  desc = "Plugin status",
})

-- Notifications
set(
  "n",
  "<leader>nn",
  "<cmd>Telescope notify<cr>",
  { desc = "Notification history" }
)

set(
  "n",
  "<leader>nl",
  "<cmd>Notifications<cr>",
  { desc = "List notifications" }
)

set("n", "<leader>nd", function()
  require("notify").dismiss({
    silent = true,
    pending = true,
  })
end, { desc = "Dismiss notifications" })

-- Code
set(
  "n",
  "<leader>ci",
  "<cmd>ConformInfo<cr>",
  { desc = "Formatter information" }
)

-- Diagnostics
set(
  "n",
  "<leader>dl",
  vim.diagnostic.setloclist,
  { desc = "Buffer diagnostics" }
)

set(
  "n",
  "<leader>dq",
  vim.diagnostic.setqflist,
  { desc = "Quickfix diagnostics" }
)

-- Toggle
set("n", "<leader>tf", function()
  vim.g.disable_autoformat =
    not vim.g.disable_autoformat

  vim.notify(
    "Autoformat: " ..
      (vim.g.disable_autoformat and "OFF" or "ON"),
    vim.log.levels.INFO,
    { title = "Conform" }
  )
end, {
  desc = "Toggle autoformat",
})

set("n", "<leader>td", function()
  vim.diagnostic.enable(
    not vim.diagnostic.is_enabled()
  )
end, {
  desc = "Toggle diagnostics",
})

-- File explorer
set("n", "<leader>ef", "<cmd>NvimTreeFocus<cr>", {
  desc = "Focus explorer",
})

set("n", "<leader>et", "<cmd>NvimTreeToggle<cr>", {
  desc = "Toggle explorer",
})

set("n", "<leader>ee", "<cmd>NvimTreeFindFile<cr>", {
  desc = "Reveal current file",
})

set("n", "<leader>er", "<cmd>NvimTreeRefresh<cr>", {
  desc = "Refresh explorer",
})

set("n", "<leader>ec", "<cmd>NvimTreeCollapse<cr>", {
  desc = "Collapse explorer",
})

-- Git: Neogit
set("n", "<leader>gg", "<cmd>Neogit<cr>", {
  desc = "Open Neogit",
})

set("n", "<leader>gc", "<cmd>Neogit commit<cr>", {
  desc = "Git commit",
})

set("n", "<leader>gp", "<cmd>Neogit push<cr>", {
  desc = "Git push",
})

set("n", "<leader>gl", "<cmd>Neogit pull<cr>", {
  desc = "Git pull",
})

-- Git: Diffview
set("n", "<leader>gdo", "<cmd>DiffviewOpen<cr>", {
  desc = "Open diff",
})

set("n", "<leader>gdc", "<cmd>DiffviewClose<cr>", {
  desc = "Close diff",
})

set("n", "<leader>gds", "<cmd>DiffviewOpen --cached<cr>", {
  desc = "Diff staged changes",
})

set("n", "<leader>gdf", "<cmd>DiffviewFileHistory %<cr>", {
  desc = "Current file history",
})

set("n", "<leader>gdh", "<cmd>DiffviewFileHistory<cr>", {
  desc = "Repository history",
})
