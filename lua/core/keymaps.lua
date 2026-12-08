-- general keybinds

-- Shorten function name
local set = vim.keymap.set

-- Clear search with <esc> (apenas no modo Normal para não interferir com cmp/terminal)
set("n", "<esc>", "<cmd>noh<cr><esc>", { desc = "Escape and clear hlsearch" })

-- Save file
set({ "i", "v", "n", "s" }, "<C-s>", "<cmd>wa<cr><esc>", { desc = "Save file" })

-- Search word under cursor
set({ "n", "x" }, "<leader>cw", "*N", { desc = "Search word under cursor" })

-- Insert single and double quotes surround selection
set("v", '"', 'di""<esc>P', { desc = "Insert double quotes surround selection" })
set("v", "'", "di''<esc>P", { desc = "Insert single quotes surround selection" })

-- Insert delimiters surround selection
set("v", "(", "di()<esc>P", { desc = "Insert () surround selection" })
set("v", "[", "di[]<esc>P", { desc = "Insert [] surround selection" })
set("v", "{", "di{}<esc>P", { desc = "Insert {} surround selection" })

-- Don't copy the replaced text after pasting in visual mode
set({ "v", "x" }, "p", 'p:let @+=@0<CR>:let @"=@0<CR>', { desc = "Don't copy replaced text" })

-- Better indenting
set("v", "<", "<gv", { desc = "Unindent line" })
set("v", ">", ">gv", { desc = "Indent line" })

-- Managers commands
set("n", "<leader>M", "<cmd>Mason<CR>", { desc = "Mason" })
set("n", "<leader>L", "<cmd>Lazy<CR>", { desc = "Lazy" })

-- Navigate in insert mode with <ctrl> hjkl keys
set("i", "<C-h>", "<Left>", { desc = "Move left" })
set("i", "<C-j>", "<Down>", { desc = "Move down" })
set("i", "<C-k>", "<Up>", { desc = "Move up" })
set("i", "<C-l>", "<Right>", { desc = "Move right" })

-- Split editor (corrigido de <C-u> para <cmd>)
set("n", "<leader>uh", "<cmd>split<CR>", { desc = "Split horizontal" })
set("n", "<leader>uv", "<cmd>vsplit<CR>", { desc = "Split vertical" })

set("n", "<leader>cn", "<cmd>set relativenumber!<CR>", { desc = "Toggle Relative Numbers" })

-- Quit
set("n", "<leader>qq", "<cmd>qa<cr>", { desc = "Quit all" })

-- Saner behavior of n and N
set("n", "n", "'Nn'[v:searchforward].'zv'", { expr = true, desc = "Next Search Result" })
set("x", "n", "'Nn'[v:searchforward]", { expr = true, desc = "Next Search Result" })
set("o", "n", "'Nn'[v:searchforward]", { expr = true, desc = "Next Search Result" })
set("n", "N", "'nN'[v:searchforward].'zv'", { expr = true, desc = "Prev Search Result" })
set("x", "N", "'nN'[v:searchforward]", { expr = true, desc = "Prev Search Result" })
set("o", "N", "'nN'[v:searchforward]", { expr = true, desc = "Prev Search Result" })

-- Toggle background dark/light
local toggle_background = function()
  if vim.o.background == "light" then
    vim.o.background = "dark"
  else
    vim.o.background = "light"
  end
end

set("n", "<leader>ub", toggle_background, { desc = "Toggle Background Color" })

-- Diagnostics (atualizado para vim.diagnostic.jump do Neovim 0.11+)
local diagnostic_goto = function(next, severity)
  local count = next and 1 or -1
  severity = severity and vim.diagnostic.severity[severity] or nil
  return function()
    vim.diagnostic.jump { count = count, severity = severity, float = true }
  end
end

set("n", "<leader>cD", vim.diagnostic.open_float, { desc = "Line Diagnostics" })
set("n", "]d", diagnostic_goto(true), { desc = "Next Diagnostic" })
set("n", "[d", diagnostic_goto(false), { desc = "Prev Diagnostic" })
set("n", "]e", diagnostic_goto(true, "ERROR"), { desc = "Next Error" })
set("n", "[e", diagnostic_goto(false, "ERROR"), { desc = "Prev Error" })
set("n", "]w", diagnostic_goto(true, "WARN"), { desc = "Next Warning" })
set("n", "[w", diagnostic_goto(false, "WARN"), { desc = "Prev Warning" })
