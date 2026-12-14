local M = {}

local agy_buf = nil
local agy_job_id = nil
local last_code_buf = nil

local function resolve_agy_bin()
  if vim.fn.executable("agy") == 1 then
    return "agy"
  end
  return vim.fn.expand("~/.gemini/bin/agy")
end

local function is_valid_agy_buf()
  return agy_buf ~= nil and vim.api.nvim_buf_is_valid(agy_buf)
end

--- Find a normal editor window (never neo-tree, floats, or quickfix/terminal drawers).
local function find_editor_win()
  local cur = vim.api.nvim_get_current_win()
  local cur_cfg = vim.api.nvim_win_get_config(cur)
  local cur_ft = vim.bo[vim.api.nvim_win_get_buf(cur)].filetype
  if cur_cfg.relative == "" and cur_ft ~= "neo-tree" and cur_ft ~= "snacks_terminal" then
    return cur
  end

  for _, win in ipairs(vim.api.nvim_tabpage_list_wins(0)) do
    local cfg = vim.api.nvim_win_get_config(win)
    local buf = vim.api.nvim_win_get_buf(win)
    local ft = vim.bo[buf].filetype
    local bt = vim.bo[buf].buftype
    if cfg.relative == "" and ft ~= "neo-tree" and ft ~= "snacks_terminal" and (bt == "" or vim.b[buf].is_antigravity) then
      return win
    end
  end

  -- Only sidebar open: open a fresh editor split to the right
  vim.cmd("rightbelow vsplit")
  return vim.api.nvim_get_current_win()
end

local function apply_agy_win_opts(win)
  vim.wo[win].number = false
  vim.wo[win].relativenumber = false
  vim.wo[win].signcolumn = "no"
end

local function restore_editor_win_opts(win)
  if not vim.api.nvim_win_is_valid(win) then
    return
  end
  local buf = vim.api.nvim_win_get_buf(win)
  if vim.b[buf].is_antigravity or vim.bo[buf].buftype ~= "" then
    return
  end
  vim.wo[win].number = true
  vim.wo[win].relativenumber = true
  vim.wo[win].signcolumn = "yes"
end

local function setup_agy_buffer(buf)
  vim.b[buf].is_antigravity = true
  vim.bo[buf].buflisted = true
  vim.bo[buf].bufhidden = "hide"

  local grp = vim.api.nvim_create_augroup("antigravity_editor_tab", { clear = true })
  vim.api.nvim_create_autocmd("BufEnter", {
    group = grp,
    buffer = buf,
    callback = function()
      apply_agy_win_opts(vim.api.nvim_get_current_win())
    end,
  })
  vim.api.nvim_create_autocmd("BufLeave", {
    group = grp,
    buffer = buf,
    callback = function()
      local win = vim.api.nvim_get_current_win()
      vim.schedule(function()
        restore_editor_win_opts(win)
      end)
    end,
  })
end

--- Open or toggle Antigravity (`agy`) as a normal editor tab/buffer (JetBrains Air style).
function M.toggle(extra_args)
  local cur_buf = vim.api.nvim_get_current_buf()

  -- Already viewing Antigravity -> jump back to the previous code buffer
  if is_valid_agy_buf() and cur_buf == agy_buf then
    if vim.fn.mode() == "t" then
      vim.cmd("stopinsert")
    end
    if last_code_buf and vim.api.nvim_buf_is_valid(last_code_buf) and last_code_buf ~= agy_buf then
      vim.api.nvim_set_current_buf(last_code_buf)
    else
      pcall(vim.cmd, "bprevious")
    end
    return
  end

  if vim.bo[cur_buf].buftype == "" and vim.bo[cur_buf].filetype ~= "neo-tree" then
    last_code_buf = cur_buf
  end

  -- If Antigravity is already running, focus its window or switch the editor window to its buffer
  if is_valid_agy_buf() then
    for _, win in ipairs(vim.api.nvim_tabpage_list_wins(0)) do
      if vim.api.nvim_win_get_buf(win) == agy_buf then
        vim.api.nvim_set_current_win(win)
        vim.cmd("startinsert")
        return
      end
    end

    local win = find_editor_win()
    vim.api.nvim_set_current_win(win)
    vim.api.nvim_win_set_buf(win, agy_buf)
    apply_agy_win_opts(win)
    vim.cmd("startinsert")
    return
  end

  -- Start a new Antigravity session in a listed editor buffer
  local cmd = { resolve_agy_bin() }
  if extra_args and extra_args ~= "" then
    for arg in extra_args:gmatch("%S+") do
      table.insert(cmd, arg)
    end
  end

  local win = find_editor_win()
  vim.api.nvim_set_current_win(win)

  local buf = vim.api.nvim_create_buf(true, false)
  vim.api.nvim_win_set_buf(win, buf)
  agy_buf = buf
  setup_agy_buffer(buf)
  apply_agy_win_opts(win)

  agy_job_id = vim.fn.jobstart(cmd, {
    term = true,
    cwd = vim.uv.cwd(),
    on_exit = function()
      vim.schedule(function()
        if agy_buf == buf then
          agy_buf = nil
          agy_job_id = nil
        end
        if vim.api.nvim_buf_is_valid(buf) then
          pcall(vim.api.nvim_buf_delete, buf, { force = true })
        end
      end)
    end,
  })

  vim.cmd("startinsert")
end

--- Copy the current file path (and visual selection range if active), open Antigravity,
--- and paste the reference directly into the `agy` prompt.
function M.send_context()
  local file = vim.fn.fnamemodify(vim.api.nvim_buf_get_name(0), ":.")
  local mode = vim.fn.mode()
  local ref = file

  if mode == "v" or mode == "V" or mode == "\22" then
    local start_line = vim.fn.line("v")
    local end_line = vim.fn.line(".")
    if start_line > end_line then
      start_line, end_line = end_line, start_line
    end
    ref = string.format("@%s#L%d-%d", file, start_line, end_line)
    vim.api.nvim_feedkeys(vim.api.nvim_replace_termcodes("<Esc>", true, false, true), "nx", false)
  else
    ref = string.format("@%s#L%d", file, vim.fn.line("."))
  end

  vim.fn.setreg("+", ref)
  local was_running = is_valid_agy_buf() and agy_job_id ~= nil
  M.toggle()

  local delay_ms = was_running and 60 or 1800
  vim.defer_fn(function()
    local job = agy_job_id or (is_valid_agy_buf() and vim.b[agy_buf].terminal_job_id)
    if job and vim.fn.jobwait({ job }, 0)[1] == -1 then
      pcall(vim.api.nvim_chan_send, job, ref .. " ")
    end
  end, delay_ms)
end

return M
