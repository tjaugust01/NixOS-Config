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

-- Move current line or selection up/down (Alt+j/k and Alt+Down/Up)
map("n", "<A-j>", "<cmd>m .+1<CR>==", { desc = "Move line down", silent = true })
map("n", "<A-k>", "<cmd>m .-2<CR>==", { desc = "Move line up", silent = true })
map("n", "<A-Down>", "<cmd>m .+1<CR>==", { desc = "Move line down", silent = true })
map("n", "<A-Up>", "<cmd>m .-2<CR>==", { desc = "Move line up", silent = true })
map("v", "<A-j>", ":m '>+1<CR>gv=gv", { desc = "Move selection down", silent = true })
map("v", "<A-k>", ":m '<-2<CR>gv=gv", { desc = "Move selection up", silent = true })
map("v", "<A-Down>", ":m '>+1<CR>gv=gv", { desc = "Move selection down", silent = true })
map("v", "<A-Up>", ":m '<-2<CR>gv=gv", { desc = "Move selection up", silent = true })

-- Jump back / forward through edit & navigation history (like JetBrains side mouse buttons)
map("n", "<A-h>", "<C-o>", { desc = "Jump back (last location)" })
map("n", "<A-l>", "<C-i>", { desc = "Jump forward (next location)" })
map("n", "<A-Left>", "<C-o>", { desc = "Jump back (last location)" })
map("n", "<A-Right>", "<C-i>", { desc = "Jump forward (next location)" })
map("n", "<X1Mouse>", "<C-o>", { desc = "Mouse back (last location)" })
map("n", "<X2Mouse>", "<C-i>", { desc = "Mouse forward (next location)" })

-- Save & quit ergonomics
map("n", "<Leader>w", "<cmd>w<CR>", { desc = "Save file" })
map("n", "<Leader>q", "<cmd>q<CR>", { desc = "Quit window" })
map("n", "<Leader>Q", "<cmd>qa<CR>", { desc = "Quit Neovim" })

-- Splits & buffers (Ctrl+W stays intact for Vim window commands)
map("n", "<Leader>sv", "<cmd>vsplit<CR>", { desc = "Split vertical" })
map("n", "<Leader>sh", "<cmd>split<CR>", { desc = "Split horizontal" })
map("n", "<Leader>bd", function()
  if package.loaded["snacks"] and Snacks.bufdelete then
    Snacks.bufdelete({ force = vim.bo.buftype == "terminal" })
  else
    vim.cmd("bdelete")
  end
end, { desc = "Close current tab/buffer" })
map("n", "<S-Tab>", "<cmd>bnext<CR>", { desc = "Next buffer" })
map("n", "<S-h>", "<cmd>bprevious<CR>", { desc = "Previous buffer" })
map("n", "<S-l>", "<cmd>bnext<CR>", { desc = "Next buffer" })
map("n", "<S-Left>", "<cmd>bprevious<CR>", { desc = "Previous buffer" })
map("n", "<S-Right>", "<cmd>bnext<CR>", { desc = "Next buffer" })

-- Directional window resize: arrow keys always move the split border in the arrow's direction
local function smart_resize(dir)
  local cur = vim.fn.winnr()
  if dir == "left" or dir == "right" then
    local at_right_edge = vim.fn.winnr("l") == cur and vim.fn.winnr("h") ~= cur
    local grow = (dir == "right") ~= at_right_edge
    vim.cmd("vertical resize " .. (grow and "+4" or "-4"))
  else
    local at_bottom_edge = vim.fn.winnr("j") == cur and vim.fn.winnr("k") ~= cur
    local grow = (dir == "down") ~= at_bottom_edge
    vim.cmd("resize " .. (grow and "+2" or "-2"))
  end
end

map("n", "<C-Up>", function() smart_resize("up") end, { desc = "Resize split up" })
map("n", "<C-Down>", function() smart_resize("down") end, { desc = "Resize split down" })
map("n", "<C-Left>", function() smart_resize("left") end, { desc = "Resize split left" })
map("n", "<C-Right>", function() smart_resize("right") end, { desc = "Resize split right" })
map("n", "<Leader><Up>", function() smart_resize("up") end, { desc = "Resize split up" })
map("n", "<Leader><Down>", function() smart_resize("down") end, { desc = "Resize split down" })
map("n", "<Leader><Left>", function() smart_resize("left") end, { desc = "Resize split left" })
map("n", "<Leader><Right>", function() smart_resize("right") end, { desc = "Resize split right" })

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
