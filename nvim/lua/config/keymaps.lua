local map = vim.keymap.set

-- Better movement on wrapped lines & centered jumps
map({ "n", "x" }, "j", "v:count == 0 ? 'gj' : 'j'", { expr = true, silent = true })
map({ "n", "x" }, "k", "v:count == 0 ? 'gk' : 'k'", { expr = true, silent = true })
map("n", "<C-d>", "<C-d>zz", { desc = "Scroll down centered" })
map("n", "<C-u>", "<C-u>zz", { desc = "Scroll up centered" })
map("n", "n", "nzzzv", { desc = "Next search result centered" })
map("n", "N", "Nzzzv", { desc = "Prev search result centered" })

-- Clear search highlight
map("n", "<Esc>", "<cmd>nohlsearch<CR>", { desc = "Clear search highlight" })

-- Stay in visual mode when indenting
map("v", "<", "<gv", { desc = "Outdent selection" })
map("v", ">", ">gv", { desc = "Indent selection" })

-- Move selected lines up/down (Alt+j / Alt+k)
map("v", "<A-j>", ":m '>+1<CR>gv=gv", { desc = "Move selection down", silent = true })
map("v", "<A-k>", ":m '<-2<CR>gv=gv", { desc = "Move selection up", silent = true })

-- Save & quit ergonomics
map("n", "<Leader>w", "<cmd>w<CR>", { desc = "Save file" })
map("n", "<Leader>q", "<cmd>q<CR>", { desc = "Quit window" })
map("n", "<Leader>Q", "<cmd>qa<CR>", { desc = "Quit Neovim" })

-- Splits & buffers (Ctrl+W stays intact for Vim window commands)
map("n", "<Leader>sv", "<cmd>vsplit<CR>", { desc = "Split vertical" })
map("n", "<Leader>sh", "<cmd>split<CR>", { desc = "Split horizontal" })
map("n", "<Leader>bd", "<cmd>bdelete<CR>", { desc = "Delete buffer" })
map("n", "<S-h>", "<cmd>bprevious<CR>", { desc = "Previous buffer" })
map("n", "<S-l>", "<cmd>bnext<CR>", { desc = "Next buffer" })

-- Window resize without awkward chords
map("n", "<C-Up>", "<cmd>resize +2<CR>", { desc = "Increase window height" })
map("n", "<C-Down>", "<cmd>resize -2<CR>", { desc = "Decrease window height" })
map("n", "<C-Left>", "<cmd>vertical resize -4<CR>", { desc = "Decrease window width" })
map("n", "<C-Right>", "<cmd>vertical resize +4<CR>", { desc = "Increase window width" })

-- AltGr-free diagnostic navigation for German QWERTZ keyboards
map("n", "<Leader>dn", function()
  vim.diagnostic.jump({ count = 1, float = true })
end, { desc = "Next diagnostic" })
map("n", "<Leader>dp", function()
  vim.diagnostic.jump({ count = -1, float = true })
end, { desc = "Previous diagnostic" })
map("n", "<Leader>dl", vim.diagnostic.open_float, { desc = "Show line diagnostics" })

-- Exit terminal insert mode easily
map("t", "<Esc><Esc>", "<C-\\><C-n>", { desc = "Exit terminal mode" })

-- UI toggles
map("n", "<Leader>uw", "<cmd>set wrap!<CR>", { desc = "Toggle line wrap" })
map("n", "<Leader>uh", function()
  vim.lsp.inlay_hint.enable(not vim.lsp.inlay_hint.is_enabled())
end, { desc = "Toggle inlay hints" })
map("n", "<Leader>ua", function()
  vim.g.auto_save = not vim.g.auto_save
  vim.notify("Autosave: " .. (vim.g.auto_save and "ON" or "OFF"))
end, { desc = "Toggle autosave" })
map("n", "<Leader>ut", function()
  vim.opt.showtabline = vim.o.showtabline == 0 and 2 or 0
end, { desc = "Toggle tabline" })
