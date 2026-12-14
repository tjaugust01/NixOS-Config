local augroup = vim.api.nvim_create_augroup
local autocmd = vim.api.nvim_create_autocmd

-- Highlight yanked text briefly
autocmd("TextYankPost", {
  group = augroup("highlight_yank", { clear = true }),
  callback = function()
    (vim.hl or vim.highlight).on_yank({ timeout = 180 })
  end,
})

-- JetBrains-style Autosave (speichert automatisch bei InsertLeave/TextChanged mit 500ms Debounce sowie bei BufLeave/FocusLost)
vim.g.auto_save = true
local autosave_timer = nil

local function stop_autosave_timer()
  if autosave_timer then
    if not autosave_timer:is_closing() then
      autosave_timer:stop()
      autosave_timer:close()
    end
    autosave_timer = nil
  end
end

local function save_if_needed(buf)
  if not vim.g.auto_save then
    return
  end
  if not vim.api.nvim_buf_is_valid(buf) then
    return
  end
  local bo = vim.bo[buf]
  local name = vim.api.nvim_buf_get_name(buf)
  if bo.buftype ~= "" or not bo.modifiable or bo.readonly or not bo.modified or name == "" then
    return
  end
  vim.api.nvim_buf_call(buf, function()
    vim.cmd("silent! update")
  end)
end

local autosave_group = augroup("jetbrains_autosave", { clear = true })

autocmd({ "BufLeave", "FocusLost" }, {
  group = autosave_group,
  callback = function(event)
    save_if_needed(event.buf)
  end,
})

autocmd("InsertEnter", {
  group = autosave_group,
  callback = stop_autosave_timer,
})

autocmd({ "InsertLeave", "TextChanged" }, {
  group = autosave_group,
  callback = function(event)
    if not vim.g.auto_save or vim.bo[event.buf].buftype ~= "" then
      return
    end
    stop_autosave_timer()
    local buf = event.buf
    autosave_timer = vim.uv.new_timer()
    autosave_timer:start(500, 0, vim.schedule_wrap(function()
      stop_autosave_timer()
      if vim.fn.mode():sub(1, 1) == "i" then
        return
      end
      save_if_needed(buf)
    end))
  end,
})

-- Keep splits balanced when terminal window resizes
autocmd("VimResized", {
  group = augroup("resize_splits", { clear = true }),
  callback = function()
    local current_tab = vim.fn.tabpagenr()
    vim.cmd("tabdo wincmd =")
    vim.cmd("tabnext " .. current_tab)
  end,
})

-- Restore cursor to last known position when reopening a file
autocmd("BufReadPost", {
  group = augroup("last_loc", { clear = true }),
  callback = function(event)
    local exclude = { "gitcommit" }
    local buf = event.buf
    if vim.tbl_contains(exclude, vim.bo[buf].filetype) or vim.b[buf].lazy_last_loc then
      return
    end
    vim.b[buf].lazy_last_loc = true
    local mark = vim.api.nvim_buf_get_mark(buf, '"')
    local lcount = vim.api.nvim_buf_line_count(buf)
    if mark[1] > 0 and mark[1] <= lcount then
      pcall(vim.api.nvim_win_set_cursor, 0, mark)
    end
  end,
})

-- Close helper/utility windows cleanly with `q`
autocmd("FileType", {
  group = augroup("close_with_q", { clear = true }),
  pattern = { "help", "qf", "checkhealth", "notify", "lspinfo", "man" },
  callback = function(event)
    vim.bo[event.buf].buflisted = false
    vim.keymap.set("n", "q", "<cmd>close<CR>", { buffer = event.buf, silent = true })
  end,
})

-- LSP buffer-local keymaps (JetBrains Ctrl+Click / gd / gr + Refactoring)
autocmd("LspAttach", {
  group = augroup("lsp_attach_keymaps", { clear = true }),
  callback = function(event)
    local buf = event.buf
    local function bmap(mode, lhs, rhs, desc)
      vim.keymap.set(mode, lhs, rhs, { buffer = buf, desc = desc })
    end

    local function lsp_or_picker(picker_name, fallback_fn)
      return function()
        if package.loaded["snacks"] and Snacks.picker and Snacks.picker[picker_name] then
          Snacks.picker[picker_name]()
        else
          fallback_fn()
        end
      end
    end

    bmap("n", "gd", lsp_or_picker("lsp_definitions", vim.lsp.buf.definition), "Go to definition")
    bmap("n", "gD", vim.lsp.buf.declaration, "Go to declaration")
    bmap("n", "gr", lsp_or_picker("lsp_references", vim.lsp.buf.references), "Find references")
    bmap("n", "gI", lsp_or_picker("lsp_implementations", vim.lsp.buf.implementation), "Go to implementation")
    bmap("n", "gy", lsp_or_picker("lsp_type_definitions", vim.lsp.buf.type_definition), "Go to type definition")

    bmap("n", "K", vim.lsp.buf.hover, "Hover documentation")
    bmap("n", "<Leader>rn", vim.lsp.buf.rename, "Rename symbol")
    bmap({ "n", "v" }, "<Leader>ca", vim.lsp.buf.code_action, "Code actions")

    -- JetBrains/VSCode Ctrl+Click (plus Alt+Click fallback if Windows Terminal intercepts Ctrl+Click)
    bmap("n", "<C-LeftMouse>", "<LeftMouse><cmd>lua vim.lsp.buf.definition()<CR>", "Ctrl+Click go to definition")
    bmap("n", "<A-LeftMouse>", "<LeftMouse><cmd>lua vim.lsp.buf.definition()<CR>", "Alt+Click go to definition")
  end,
})
